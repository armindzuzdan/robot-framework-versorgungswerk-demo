# robot-framework-versorgungswerk-demo

Dieses Projekt ist ein lokal ausführbares QA-Portfolio-Projekt für Bewerbungen im Bereich Softwaretest und Qualitätssicherung. Es demonstriert fachliche Testfalldokumentation, automatisierte positive und negative Testfälle mit Robot Framework sowie eine einfache, wartbare Keyword-Struktur.

## Fachlicher Hintergrund

Die Demo-Anwendung bildet vereinfachte Abläufe eines berufsständischen Versorgungswerks ab. Im Fokus stehen Stammdaten von Mitgliedern, Beitragserfassung, Zahlungsstatus und reproduzierbare Fehleranalyse. Die App ist bewusst klein gehalten, damit die Testlogik und die Qualitätssicherungs-Arbeitsweise im Vordergrund stehen.

## Technologien

- Python
- Flask
- Robot Framework
- SeleniumLibrary
- HTML-Templates mit Jinja2
- In-Memory-Datenhaltung für eine einfache lokale Demo

## Projektstruktur

```text
robot-framework-versorgungswerk-demo/
├── app/
│   ├── app.py
│   ├── requirements.txt
│   └── templates/
├── tests/
│   ├── login.robot
│   ├── members.robot
│   └── contributions.robot
├── resources/
│   ├── keywords.robot
│   └── variables.robot
├── docs/
│   ├── testfaelle.md
│   └── beispiel-bugreport.md
├── README.md
└── .gitignore
```

## Installation

Voraussetzung: Python 3.10 oder neuer sowie ein installierter Chrome-Browser.

```powershell
cd robot-framework-versorgungswerk-demo
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r app\requirements.txt
pip install robotframework robotframework-seleniumlibrary
```

Selenium Manager lädt bei aktuellen Selenium-Versionen den passenden ChromeDriver automatisch. Falls das lokal nicht funktioniert, muss ein zur Chrome-Version passender ChromeDriver im `PATH` verfügbar sein.

## Web-App starten

```powershell
cd robot-framework-versorgungswerk-demo
.\.venv\Scripts\Activate.ps1
python app\app.py
```

Die Anwendung ist danach unter `http://127.0.0.1:5000` erreichbar.

Login-Daten:

- Benutzer: `testuser`
- Passwort: `password123`

## Robot-Tests ausführen

Die Web-App muss während des Testlaufs gestartet sein.

```powershell
cd robot-framework-versorgungswerk-demo
.\.venv\Scripts\Activate.ps1
robot tests
```

Robot Framework erzeugt nach dem Lauf unter anderem:

- `report.html`
- `log.html`
- `output.xml`

## Teststruktur

Die Tests sind fachlich nach Funktionsbereichen getrennt:

- `tests/login.robot`: Login und Fehlermeldung bei falschem Passwort
- `tests/members.robot`: Mitgliederanlage, Validierung, Suche und Bearbeitung
- `tests/contributions.robot`: Beitragserfassung und Änderung des Zahlungsstatus

Wiederverwendbare Testschritte liegen in `resources/keywords.robot`. Testdaten und zentrale Konfiguration wie URL, Browser und Login-Daten liegen in `resources/variables.robot`.

Jeder Robot-Test setzt die Testdaten über einen lokalen Reset-Endpunkt zurück. Dadurch sind die Testfälle unabhängig voneinander und reproduzierbar ausführbar.

## Dokumentation

- `docs/testfaelle.md` enthält die fachliche Testfalldokumentation.
- `docs/beispiel-bugreport.md` zeigt einen beispielhaften Bugreport mit Reproduktionsschritten, Erwartung, tatsächlichem Verhalten und möglicher Ursache.

## Portfolio-Hinweis

Dieses Projekt wurde als QA-/Robot-Framework-Portfolio-Projekt erstellt. Es soll zeigen, dass fachliche Anforderungen verstanden, dokumentiert und mit automatisierten Tests reproduzierbar geprüft werden können.
