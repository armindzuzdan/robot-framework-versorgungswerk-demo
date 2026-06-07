# Beispiel-Bugreport

## Titel

Validierungsfehler wird beim Anlegen eines Mitglieds ohne Nachname nicht angezeigt

## Umgebung

- Anwendung: Versorgungswerk Demo
- Version: lokale Portfolio-Version
- Browser: Chrome
- Betriebssystem: Windows
- Testart: manueller Regressionstest / automatisierbarer Robot-Framework-Test

## Schritte zur Reproduktion

1. Web-App starten.
2. Mit Benutzer `testuser` und Passwort `password123` einloggen.
3. Seite `Mitglieder` öffnen.
4. Felder `Vorname`, `Beruf` und `Mitgliedsnummer` ausfüllen.
5. Feld `Nachname` leer lassen.
6. Button `Mitglied speichern` klicken.

## Erwartetes Verhalten

Die Anwendung verhindert das Speichern und zeigt die Fehlermeldung `Bitte alle Pflichtfelder ausfüllen.` an.

## Tatsächliches Verhalten

Das Mitglied wird trotz fehlendem Nachnamen gespeichert.

## Schweregrad

Mittel. Stammdaten können unvollständig gespeichert werden, wodurch spätere Beitrags- oder Zahlungsprozesse fachlich fehleranfällig werden.

## Mögliche Ursache

Die serverseitige Pflichtfeldprüfung berücksichtigt das Feld `Nachname` nicht oder prüft nur, ob die Mitgliedsnummer vorhanden ist.
