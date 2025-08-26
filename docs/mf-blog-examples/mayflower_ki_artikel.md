# Zu menschlich für die KI? Warum wir das Developerportal jetzt neu denken müssen

## Die stille Revolution in der Softwareentwicklung

In den letzten Monaten hat sich in der Softwareentwicklung eine stille Revolution vollzogen. Werkzeuge wie Claude Code, Cursor und RooCode haben begonnen, die Art und Weise zu verändern, wie wir Code schreiben, verstehen und warten. Diese KI-gestützten Entwicklungsumgebungen sind mehr als nur intelligente Autovervollständigungen – sie sind vollwertige Entwicklungspartner, die Code verstehen, analysieren, generieren, ausführend und testen können. Doch mit ihrer Einführung wird eine grundsätzliche Schwäche unserer bisherigen Entwicklungsinfrastruktur sichtbar: **Unsere Developerportale sind für Menschen gebaut, nicht für die Zusammenarbeit von Mensch und Maschine.**

Um zu verstehen, warum diese Transformation so tiefgreifend ist, müssen wir zunächst betrachten, wie Developerportale entstanden sind und welche Rolle sie bisher spielten.

## Das Problem der Wissensverteilung

In großen Softwareorganisationen wuchs mit der Zeit das Problem der Wissensverteilung. Wie findet ein Entwickler heraus, welche APIs bereits existieren? Wo ist die Dokumentation der Datenbankstruktur? Welche Architekturprinzipien gelten im Unternehmen? Developerportale waren die Antwort – zentrale Anlaufstellen, an denen all dieses Wissen gesammelt und durchsuchbar gemacht wurde.

Das Self-Service-Paradigma dieser Portale war revolutionär. Entwickler mussten nicht mehr Kollegen fragen oder in verstreuten Dokumenten suchen. Sie konnten selbstständig die benötigten Informationen finden. Doch dieser Ansatz hatte einen inhärenten Flaw: Er erforderte, dass der Entwickler wusste, wonach er suchte, und die Zeit hatte, danach zu suchen. In der Praxis bedeutete das oft, dass wichtige Informationen übersehen wurden, Standards nicht eingehalten oder das Rad neu erfunden wurde, weil niemand wusste, dass eine Lösung bereits existierte.

## Das Potenzial der KI-Agenten

KI-Code-Agenten ändern diese Gleichung fundamental. Sie können nicht nur Code verstehen und generieren, sondern auch komplexe Zusammenhänge erfassen, Muster erkennen und Wissen aus verschiedenen Quellen synthetisieren. Ein Agent kann HTML-Seiten lesen, Diagramme interpretieren und Prosa-Dokumentation verstehen – genau wie ein menschlicher Entwickler auch. Dabei hier liegt noch nicht das eigentlich spannende Potenzial.

Der entscheidende Unterschied liegt in der **Geschwindigkeit und Vollständigkeit**, mit der sie Informationen verarbeiten können. Während ein menschlicher Entwickler vielleicht eine Stunde braucht, um sich durch die Dokumentation eines Systems zu arbeiten, kann ein Agent dies in Sekunden tun. Noch wichtiger: Er kann dies für alle relevanten Systeme gleichzeitig tun. Er kann die gesamte Codebasis, alle API-Dokumentationen, sämtliche Architekturdiagramme und alle Coding-Standards gleichzeitig im Kontext halten.

Und genau hier stoßen wir auf die Grenzen der aktuellen Developerportale. Sie sind darauf ausgelegt, dass Menschen sie aktiv nutzen – dass jemand eine Suchfunktion bedient, durch Menüs navigiert, Seiten aufruft. Für einen Agenten ist das, als müsste er durch einen Flaschenhals arbeiten. Er könnte theoretisch jede Seite crawlen und jede Information extrahieren, aber das wäre ineffizient und fehleranfällig. Was wir brauchen, ist eine neue Art der Wissensbereitstellung – eine, die die Fähigkeiten der Agenten voll ausnutzt.

## MCP: Die Brücke zwischen Wissen und Aktion

An dieser Stelle kommt das **Model Context Protocol (MCP)** ins Spiel. MCP ist nicht einfach nur eine weitere API-Spezifikation. Es ist ein Paradigmenwechsel in der Art, wie wir Wissen verfügbar machen. Der Agent muss nicht mehr wissen, wonach er suchen soll – alle relevanten Informationen sind bereits Teil seines Arbeitskontexts.

Ein menschlicher Entwickler, der an einem Payment-Service arbeitet, müsste normalerweise verschiedene Ressourcen konsultieren. Er würde die API-Dokumentation der Zahlungsdienstleister nachschlagen, die internen Sicherheitsrichtlinien durchlesen, bestehende Implementierungen als Referenz heranziehen und die Compliance-Anforderungen prüfen. Jeder dieser Schritte erfordert Zeit und birgt das Risiko, dass etwas übersehen wird.

Mit agentischen Lösungen mit MCP ist all dieses Wissen verfügbar, sobald der Entwickler beginnt, am Payment-Service zu arbeiten. Der Agent hat nicht nur Zugriff auf diese Informationen – sie sind integraler Bestandteil seines Verständnisses der Aufgabe. Er weiß um die Sicherheitsanforderungen, kennt die Best Practices, versteht die regulatorischen Constraints und kann auf bewährte Patterns zurückgreifen. Die Recherche, die früher Aufgabe des Menschen war, wird zur Aufgabe der Maschine.

### Kontextualisiertes und vernetztes Wissen

Diese Integration geht weit über das hinaus, was mit traditionellen Ansätzen möglich wäre. Es geht nicht darum, dass der Agent eine REST-API aufruft, wenn er eine Information braucht. Das relevante Wissen ist verfügbar, kontextualisiert und vernetzt. Der Agent versteht nicht nur die einzelnen Informationen, sondern auch ihre Zusammenhänge. Er weiß, dass eine Änderung in der Authentifizierung Auswirkungen auf die mobilen Clients hat, dass bestimmte Datenfelder aus Compliance-Gründen verschlüsselt werden müssen und das Team eine Präferenz für bestimmte Architekturmuster hat.

## Von statischen zu lebenden Standards

Diese neue Art der verarbeitbaren Wissensbereitstellung ermöglicht einen umfassenden Wandel im Umgang mit Standards und Best Practices. In traditionellen Developerportalen existieren Standards als Dokumente. Sie beschreiben, wie Code aussehen sollte, welche Patterns zu verwenden sind, welche Sicherheitsmaßnahmen zu treffen sind. Die Umsetzung bleibt dem Entwickler überlassen, und die Überprüfung erfolgt bestenfalls durch Code-Reviews oder Linting-Tools.

Mit KI-Agenten und MCP werden **Standards zu lebendigem, ausführbarem Wissen**. Das Portal stellt nicht nur die Beschreibung eines Standards bereit, sondern den Kontext, den ein Agent benötigt, um standardkonformen Code zu generieren. Dies umfasst nicht nur die Regeln selbst, sondern auch Beispielimplementierungen, die verwendeten Libraries, unternehmensspezifische Anpassungen und die Erfahrungen aus vergangenen Projekten.

### Beispiel: Event-Sourcing

Nehmen wir ein konkretes Beispiel: Event-Sourcing. In einem traditionellen Portal würde man eine Seite finden, die erklärt, was Event-Sourcing ist, wann es verwendet werden sollte und wie es grundsätzlich implementiert wird. Ein agentisches Portal geht viel weiter. Es stellt dem Agenten nicht nur das theoretische Wissen zur Verfügung, sondern auch die konkrete Implementierung im Unternehmenskontext:

- Welche Event-Store-Lösung wird verwendet?
- Wie sieht das Schema für Events aus?
- Welche Naming-Conventions gelten?
- Wie werden Events versioniert?
- Wie erfolgt die Integration mit dem bestehenden System?

Der Agent generiert dann nicht einfach Code nach einem Template. Er wendet die Prinzipien kontextgerecht an und prüft, ob es so funktioniert. Wenn er eine neue Aggregate-Root implementiert, berücksichtigt er automatisch die Unternehmensstandards für Event-Sourcing.

### Kontinuierliche Anwendung durch Ambient Agents

Diese Transformation geht noch einen Schritt weiter. Standards werden nicht nur bei der Erstellung neuen Codes angewendet, sondern wirken durch **Ambient Agents** kontinuierlich auf bestehenden Code. Die Agenten arbeitet im Hintergrund und identifizieren Code, der nicht den aktuellen Standards entspricht:

- Eine Methode mit zu hoher zyklomatischer Komplexität wird automatisch refactored
- Eine Klasse, die das Single Responsibility Principle verletzt, wird aufgeteilt
- Feature Envy wird durch Move Method Refactorings behoben

## Die Evolution der menschlichen Rolle

Diese Automatisierung führt zu einer umfänglichen Veränderung der Rolle des menschlichen Entwicklers. Wir bewegen uns weg von einer Welt, in der Entwickler primär Code schreiben, hin zu einer, in der sie primär **Intentionen definieren und Ergebnisse validieren**. Der Mensch wird zum Supervisor eines autark laufenden Systems, das die eigentliche Implementierungsarbeit übernimmt.

### Beispiel: Fehlerbehandlung

Diese Transformation wird besonders deutlich bei der Fehlerbehandlung. In der traditionellen Welt würde ein Production Bug etwa so ablaufen: Ein Alarm geht ein, ein Entwickler wird per Alerting benachrichtigt, er muss sich in verschiedene Systeme einloggen, Logs analysieren, den Fehler reproduzieren, eine Lösung entwickeln, diese testen und deployen. Jeder dieser Schritte erfordert Kontextwechsel und Zeit.

Mit der Integration von Monitoring, Alerting und Observability in Agenten – und deren Auffindbarkeit im Developerportal – ändert sich dieser Ablauf. Der Agent hat Zugriff auf die relevanten Informationen: Stacktraces, betroffene Services, Metriken vor und nach dem Auftreten des Fehlers, ähnliche historische Incidents, die letzten Änderungen im betroffenen Bereich. Er kann den Fehler nicht nur analysieren, sondern auch sofort Lösungsvorschläge generieren oder – bei eindeutigen Fällen – automatisch fixen.

### Neue Fähigkeiten erforderlich

Der menschliche Entwickler übernimmt in diesem Prozess eine überwachende und entscheidende Rolle. Diese neue Rolle erfordert andere Fähigkeiten als die traditionelle Entwicklung:

- Statt Syntax-Details zu kennen, muss der Entwickler Systemzusammenhänge verstehen
- Statt Implementierungsdetails zu beherrschen, muss er Architekturprinzipien anwenden können
- Statt Code zu schreiben, muss er Code reviewen und validieren können – und das in einer Geschwindigkeit, die mit der Produktivität der Agenten Schritt hält

## Das Ende der Vernachlässigung

In der Softwareentwicklung gibt es drei Bereiche, die traditionell unter Zeitdruck leiden: **Dokumentation, Tests und der Abbau technischer Schulden**. Sie alle teilen dasselbe Schicksal – sie bieten keinen unmittelbar sichtbaren Geschäftswert, ihre Vernachlässigung rächt sich erst später, und es gibt immer wichtigere Dinge zu tun. Mit KI-Agenten ändert sich diese Dynamik. Was früher aufgeschoben wurde, geschieht nun automatisch und kontinuierlich.

### Automatische Dokumentation

Beginnen wir mit der Dokumentation. Jeder, der in der Softwareentwicklung arbeitet, kennt das Problem: Dokumentation ist immer das Erste, was bei Zeitdruck vernachlässigt wird, und das Letzte, was aktualisiert wird.

Mit KI-Agenten wird **Dokumentation zum Nebenprodukt der Entwicklung**. Der entscheidende Unterschied liegt darin, dass der Agent den Code nicht nur schreibt, sondern auch versteht. Er kennt die Intention hinter den Zeilen, die Zusammenhänge zwischen Komponenten, die Gründe für Architekturentscheidungen.

#### Mehrstufige Dokumentation

**Inline-Dokumentation:** Der Agent generiert Inline-Dokumentation, die über das hinausgeht, was Menschen typischerweise schreiben würden. Er dokumentiert nicht nur, was eine Funktion tut, sondern auch warum sie es tut, welche Annahmen getroffen wurden, welche Alternativen verworfen wurden und warum.

**API-Dokumentation:** Eine Ebene höher entsteht automatisch API-Dokumentation, die sich von generischen, generierten Docs unterscheidet. Der Agent versteht nicht nur die Signatur einer Methode, sondern ihren Verwendungskontext. Diese Dokumentation ist immer synchron mit dem Code.

**Architekturdokumentation:** Auf der Architekturebene generiert der Agent nicht nur Diagramme, sondern eine vollständige Architekturdokumentation nach etablierten Standards wie ARC42. Er dokumentiert die Treiber hinter Architekturentscheidungen, die verworfenen Alternativen, die akzeptierten Trade-offs.

### Die Neuerfindung der Qualitätssicherung

Die Transformation der Testlandschaft ist ebenso dramatisch. Tests wurden traditionell als notwendiges Übel betrachtet – etwas, das man schreibt, weil es Best Practice ist, aber was die eigentliche Entwicklung verlangsamt.

KI-Agenten verändern diese Gleichung fundamental. **Tests entstehen nicht mehr nachträglich, sondern parallel zum Code**. Der Agent versteht, was der Code tun soll, und generiert Tests, die diese Intention validieren. Aber er geht weit darüber hinaus und analysiert den Code auf mögliche Fehlerpunkte.

#### Beispiel: Umfassende Testgenerierung

Eine Funktion, die Benutzereingaben validiert: Ein menschlicher Entwickler würde vielleicht Tests für gültige und offensichtlich ungültige Eingaben schreiben. Der Agent generiert zusätzlich Tests für Grenzfälle:

- Unicode-Zeichen
- Sehr lange Strings
- Null-Bytes
- Verschiedene Encodings

#### Property-Based Testing wird zur Normalität

Property-Based Testing, lange eine Nische für Spezialisten, wird zur Normalität. Der Agent versteht die Invarianten des Systems und generiert Tests, die diese mit zufälligen Eingaben prüfen. Eine Sortierfunktion wird nicht nur mit ein paar Beispiel-Arrays getestet, sondern mit Tausenden zufällig generierten Arrays verschiedener Größen, Typen und Eigenschaften.

### Der kontinuierliche Kampf gegen technische Schulden

Der vielleicht dramatischste Wandel betrifft den Umgang mit technischen Schulden. In der traditionellen Entwicklung akkumulieren sich diese kontinuierlich. Mit der Zeit wird das System immer schwerer zu warten, Änderungen werden riskanter, die Entwicklung verlangsamt sich.

**KI-Agenten durchbrechen diesen Teufelskreis.** Sie arbeiten kontinuierlich im Hintergrund an der Verbesserung der Codequalität. Diese Arbeit ist nicht oberflächlich – es geht nicht nur um Formatierung oder simple Refactorings.

#### Verschiedene Arten der kontinuierlichen Verbesserung

**Code Smell Behebung:** Der Agent identifiziert und behebt Code Smells auf allen Ebenen. Eine Methode mit hoher zyklomatischer Komplexität wird intelligent refactored. Eine God Class wird basierend auf Cohäsion und Coupling in sinnvolle, kleinere Klassen zerlegt.

**Dependency Updates:** Werden kontinuierlich durchgeführt. Der Agent versteht nicht nur, welche Updates verfügbar sind, sondern auch ihre Auswirkungen. Er führt die Updates in kleinen, sicheren Schritten durch.

**Performance-Optimierungen:** Werden proaktiv angegangen. Der Agent analysiert Hot Paths, identifiziert ineffiziente Algorithmen und optimiert sie, bevor sie zum Problem werden.

**Sicherheitshärtung:** Geschieht kontinuierlich. SQL-Queries werden auf Injection-Anfälligkeit geprüft, Kryptographie-Code wird modernisiert, Input-Validierung wird verstärkt.

### Die Synergie der automatischen Verbesserung

Das wirklich Spannende ist die **Synergie zwischen diesen drei Bereichen**. Dokumentation, Tests und Code-Qualität verstärken sich gegenseitig. Bessere Tests machen Refactorings sicherer. Bessere Dokumentation macht den Code verständlicher für zukünftige Verbesserungen. Sauberer Code ist einfacher zu testen und zu dokumentieren.

Diese kontinuierliche, ganzheitliche Verbesserung führt zu einem Phänomen, das in der traditionellen Entwicklung unbekannt ist: **Software, die mit der Zeit besser wird statt schlechter**.

## Die Herausforderung der Skalierung

Mit all diesen Möglichkeiten entsteht eine neue Herausforderung: Wie organisiert man die schiere Menge an verfügbaren Services, Kontexten und Informationen? Ein modernes Unternehmen hat Hunderte von Services, Tausende von Methoden und Dokumentationsseiten.

Die Antwort liegt in **intelligenten Discovery-Mechanismen**. MCP-Registries funktionieren dabei wie Service-Discovery-Systeme, aber für Wissen, Daten und Werkzeuge der Agenten. Sie wissen nicht nur, welche Services existieren, sondern verstehen auch deren Capabilities, Abhängigkeiten und Nutzungsmuster.

### Technologien für semantisches Verständnis

Technologien wie **GraphRAG** ermöglichen es, semantische Zusammenhänge zu verstehen und zu nutzen. Das System versteht, dass der „Bestell-Service" und der „Order-Service" dasselbe meinen, dass Changes in der Authentifizierung alle Services betreffen, die User-Daten verarbeiten.

Ein großer Benefit ist die **proaktive Natur** dieser Systeme. Sie warten nicht darauf, dass jemand nach Informationen sucht – sie bringen relevante Informationen proaktiv in den Kontext.

## Deep Architecture

Diese Entwicklungen resultieren in etwas, das man als **„Deep Architecture"** bezeichnen kann. Es ist die Fähigkeit, Softwaresysteme nicht nur lokal zu optimieren, sondern ganzheitlich zu durchdenken und zu gestalten.

### Beispiel: Microservices-Entscheidung

Nehmen wir die Entscheidung, einen Monolithen in Microservices aufzuteilen. Traditionell basiert diese Entscheidung auf Erfahrung, Bauchgefühl und bestenfalls einigen lokalen Metriken. Ein Agent kann diese Entscheidung auf einer völlig anderen Grundlage treffen:

- Analyse der tatsächlichen Abhängigkeiten im Code
- Simulation der Auswirkungen auf die Latenz
- Berechnung der zusätzlichen Infrastrukturkosten
- Bewertung der erhöhten operativen Komplexität
- Analyse historischer Deployment-Patterns
- Bewertung der Auswirkungen auf die Entwicklungsgeschwindigkeit

Das Ergebnis sind Architekturentscheidungen, die nicht nur technisch sauber sind, sondern auch praktisch umsetzbar.

## Die Transformation ist im Gange

Diese Vision ist keine ferne Zukunft – sie realisiert sich bereits heute. MCP ist bei vielen Entwicklern bereits Standard, nicht mehr Experiment. Unternehmen wie Atlassian bieten produktive MCP-Implementierungen, die täglich genutzt werden. Backstage entwickelt aktiv an der Integration.

Was wir erleben, ist nicht die Einführung einer neuen Technologie, sondern eine **fundamentale Transformation der Softwareentwicklung**. Das Developerportal wandelt sich vom Informationsrepository zum Hinterkopf der Entwicklungsorganisation. Es ist nicht mehr der Ort, an dem Wissen abgelegt wird, sondern der Ort, an dem Wissen lebendig wird und direkt und automatisiert in den Entwicklungsprozess einfließt.

### Ökonomische Potenziale

Die ökonomischen Potenziale dieser Transformation sind groß. Teams, die ihre Entwicklungsumgebung agentisch gestalten, erreichen nicht nur eine höhere Geschwindigkeit – sie produzieren qualitativ bessere Software. Code, der von Anfang an alle Standards erfüllt, vollständig getestet und dokumentiert ist. Systeme, die kontinuierlich besser werden, statt zu verrotten.

**Die Frage ist nicht mehr, ob diese Transformation kommt – sie ist bereits im Gange.** Die Frage ist, wie schnell Organisationen sie vollziehen können. Diejenigen, die früh adoptieren, werden nicht nur einen Produktivitätsvorteil haben.

---

*Quelle: [Mayflower Blog](https://blog.mayflower.de/21181-ki-agenten-developerportal.html)*