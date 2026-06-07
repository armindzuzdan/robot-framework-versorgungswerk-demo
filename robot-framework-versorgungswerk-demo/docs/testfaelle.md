# Testfalldokumentation

| Testfall-ID | Testfallname | Vorbedingung | Testschritte | Erwartetes Ergebnis | Testart |
| --- | --- | --- | --- | --- | --- |
| TC-001 | Erfolgreicher Login | Web-App ist gestartet. | 1. Login-Seite öffnen<br>2. Benutzer `testuser` eingeben<br>3. Passwort `password123` eingeben<br>4. Login absenden | Benutzer wird zur Mitgliederverwaltung weitergeleitet. | positiv |
| TC-002 | Login mit falschem Passwort | Web-App ist gestartet. | 1. Login-Seite öffnen<br>2. Benutzer `testuser` eingeben<br>3. Falsches Passwort eingeben<br>4. Login absenden | Fehlermeldung `Benutzername oder Passwort ist falsch.` wird angezeigt. | negativ |
| TC-003 | Mitglied mit gültigen Daten anlegen | Benutzer ist angemeldet. | 1. Mitgliederseite öffnen<br>2. Vorname, Nachname, Beruf und Mitgliedsnummer eingeben<br>3. Formular speichern | Mitglied wird angelegt und in der Mitgliederliste angezeigt. | positiv |
| TC-004 | Mitglied ohne Pflichtfelder anlegen | Benutzer ist angemeldet. | 1. Mitgliederseite öffnen<br>2. Pflichtfelder leer lassen<br>3. Formular speichern | Validierungsfehler `Bitte alle Pflichtfelder ausfüllen.` wird angezeigt. | negativ |
| TC-005 | Angelegtes Mitglied über Suche finden | Benutzer ist angemeldet und Mitglied existiert. | 1. Mitgliedsnummer in Suche eingeben<br>2. Suche ausführen | Mitglied wird im Suchergebnis mit Stammdaten angezeigt. | positiv |
| TC-006 | Mitgliedsdaten bearbeiten | Benutzer ist angemeldet und Mitglied existiert. | 1. Bearbeitungsseite öffnen<br>2. Vorname und Beruf ändern<br>3. Änderungen speichern | Aktualisierte Mitgliedsdaten werden in der Mitgliederliste angezeigt. | positiv |
| TC-007 | Beitrag für Mitglied erfassen | Benutzer ist angemeldet und Mitglied existiert. | 1. Beitragsseite öffnen<br>2. Mitgliedsnummer, Betrag, Monat und Status `offen` eingeben<br>3. Beitrag speichern | Beitrag wird erfasst und in der Beitragsliste angezeigt. | positiv |
| TC-008 | Zahlungsstatus von offen auf bezahlt ändern | Benutzer ist angemeldet und offener Beitrag existiert. | 1. Beitragsseite öffnen<br>2. Status auf `bezahlt` ändern<br>3. Änderung speichern | Beitragsliste zeigt Zahlungsstatus `bezahlt`. | positiv |
