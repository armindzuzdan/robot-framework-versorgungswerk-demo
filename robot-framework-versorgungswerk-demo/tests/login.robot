*** Settings ***
Documentation     Tests für die Login-Funktion der Versorgungswerk-Demo.
Resource          ../resources/keywords.robot
Test Setup        Browser Öffnen
Test Teardown     Browser Schließen

*** Test Cases ***
Erfolgreicher Login
    Mit Gültigen Zugangsdaten Einloggen
    Page Should Contain    Mitglied anlegen
    Page Should Contain    Beiträge

Login Mit Falschem Passwort Zeigt Fehlermeldung
    Mit Zugangsdaten Einloggen    ${USERNAME}    ${WRONG_PASSWORD}
    Wait Until Page Contains    Benutzername oder Passwort ist falsch.
    Page Should Contain Element    id:login-error


Login und seite Schließen  
    Mit Gültigen Zugangsdaten Einloggen
    Close Browser