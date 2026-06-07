# Robot Framework Versorgungswerk Demo

QA-Portfolio-Projekt fuer Softwaretest und Qualitaetssicherung mit Robot Framework, SeleniumLibrary und einer kleinen Flask-Web-App.

Das Projekt zeigt anhand einer fachlich angelehnten Anwendung fuer ein berufsstaendisches Versorgungswerk, wie Testfaelle dokumentiert, automatisiert ausgefuehrt und Fehler reproduzierbar analysiert werden koennen.

## Ziel des Projekts

Dieses Repository wurde als Bewerbungs- und Portfolio-Projekt erstellt. Es soll zeigen, dass ich:

- fachliche Anforderungen in Testfaelle uebersetzen kann
- positive und negative Tests automatisieren kann
- Robot Framework mit SeleniumLibrary praktisch einsetzen kann
- wiederverwendbare Keywords und zentrale Variablen nutze
- Testergebnisse und Fehler nachvollziehbar dokumentiere

## Fachlicher Kontext

Die Demo-Anwendung bildet vereinfachte Ablaeufe aus dem Umfeld eines Versorgungswerks ab:

- Login
- Mitgliederverwaltung
- Stammdatenpflege
- Beitragserfassung
- Zahlungsstatus von Beitraegen
- Validierungs- und Fehlermeldungen

Der Fokus liegt nicht auf einer komplexen Produktiv-Anwendung, sondern auf einer sauberen und gut nachvollziehbaren QA-Demo.

## Funktionen der Web-App

- Login mit gueltigen und ungueltigen Zugangsdaten
- Mitglied anlegen
- Pflichtfeldvalidierung bei Mitgliedsdaten
- Mitglied suchen
- Mitglied bearbeiten
- Beitrag fuer ein Mitglied erfassen
- Zahlungsstatus von `offen` auf `bezahlt` aendern

## Technologien

- Python
- Flask
- Robot Framework
- SeleniumLibrary
- HTML/Jinja2 Templates
- In-Memory-Datenhaltung fuer einfache lokale Testbarkeit

## Projektstruktur

```text
robot-framework-versorgungswerk-demo/
|-- app/
|   |-- app.py
|   |-- requirements.txt
|   `-- templates/
|-- tests/
|   |-- login.robot
|   |-- members.robot
|   `-- contributions.robot
|-- resources/
|   |-- keywords.robot
|   `-- variables.robot
|-- docs/
|   |-- testfaelle.md
|   `-- beispiel-bugreport.md
|-- README.md
`-- .gitignore
```

## Automatisierte Testfaelle

Die Robot-Tests decken folgende Szenarien ab:

| Bereich | Testfall |
| --- | --- |
| Login | Erfolgreicher Login |
| Login | Login mit falschem Passwort zeigt Fehlermeldung |
| Mitglieder | Mitglied mit gueltigen Daten anlegen |
| Mitglieder | Mitglied ohne Pflichtfelder zeigt Validierungsfehler |
| Mitglieder | Angelegtes Mitglied ueber Suche finden |
| Mitglieder | Mitgliedsdaten bearbeiten |
| Beitraege | Beitrag fuer Mitglied erfassen |
| Beitraege | Zahlungsstatus von offen auf bezahlt aendern |

## Installation

Voraussetzungen:

- Python 3.10 oder neuer
- Google Chrome

```powershell
cd robot-framework-versorgungswerk-demo
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r app\requirements.txt
pip install robotframework robotframework-seleniumlibrary
```

## Web-App starten

```powershell
cd robot-framework-versorgungswerk-demo
.\.venv\Scripts\Activate.ps1
python app\app.py
```

Danach ist die Anwendung erreichbar unter:

```text
http://127.0.0.1:5000
```

Login-Daten:

```text
Benutzer: testuser
Passwort: password123
```

## Robot-Tests ausfuehren

Die Flask-App muss waehrend des Testlaufs laufen.

Alle Tests:

```powershell
robot tests
```

Nur Login-Tests:

```powershell
robot tests\login.robot
```

Ein einzelner Testfall:

```powershell
robot --test "Erfolgreicher Login" tests\login.robot
```

Ergebnisse werden standardmaessig hier erzeugt:

```text
output.xml
log.html
report.html
```

`report.html` bietet eine kompakte Testuebersicht. `log.html` enthaelt die detaillierten Schritte, Keywords, Argumente und Fehlermeldungen.

## Testdesign

Die Tests sind bewusst lesbar und wartbar aufgebaut:

- `tests/*.robot` enthaelt die fachlichen Testfaelle
- `resources/keywords.robot` enthaelt wiederverwendbare Aktionen
- `resources/variables.robot` enthaelt Testdaten und Konfiguration
- `docs/testfaelle.md` dokumentiert die fachlichen Testfaelle
- `docs/beispiel-bugreport.md` zeigt einen beispielhaften Bugreport

Beispiel fuer ein wiederverwendbares Keyword:

```robot
Mitglied Anlegen
    [Arguments]    ${first_name}    ${last_name}    ${profession}    ${member_number}
    Go To    ${BASE_URL}/members
    Input Text    id:first_name    ${first_name}
    Input Text    id:last_name    ${last_name}
    Input Text    id:profession    ${profession}
    Input Text    id:member_number    ${member_number}
    Click Button    id:create-member-button
```

## Dokumentation

- [Testfalldokumentation](docs/testfaelle.md)
- [Beispiel-Bugreport](docs/beispiel-bugreport.md)

## Hinweis

Dieses Projekt ist als QA-/Robot-Framework-Portfolio-Projekt entstanden und kann lokal ausgefuehrt, erweitert und fuer Bewerbungsgespraeche demonstriert werden.
