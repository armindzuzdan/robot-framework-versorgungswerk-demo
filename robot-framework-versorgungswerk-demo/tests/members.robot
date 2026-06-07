*** Settings ***
Documentation     Tests für Mitgliederverwaltung, Suche und Bearbeitung.
Resource          ../resources/keywords.robot
Test Setup        Browser Öffnen
Test Teardown     Browser Schließen

*** Test Cases ***
Mitglied Mit Gültigen Daten Anlegen
    Mit Gültigen Zugangsdaten Einloggen
    Mitglied Anlegen    ${MEMBER_FIRST_NAME}    ${MEMBER_LAST_NAME}    ${MEMBER_PROFESSION}    ${MEMBER_NUMBER}
    Wait Until Page Contains    Mitglied wurde angelegt.
    Page Should Contain    ${MEMBER_NUMBER}
    Page Should Contain    ${MEMBER_FIRST_NAME}

Mitglied Ohne Pflichtfelder Zeigt Validierungsfehler
    Mit Gültigen Zugangsdaten Einloggen
    Mitglied Ohne Pflichtfelder Absenden
    Wait Until Page Contains    Bitte alle Pflichtfelder ausfüllen.
    Page Should Contain Element    id:message-error

Angelegtes Mitglied Über Suche Finden
    Mit Gültigen Zugangsdaten Einloggen
    Standardmitglied Anlegen
    Mitglied Suchen    ${MEMBER_NUMBER}
    Wait Until Page Contains Element    id:search-result
    Page Should Contain    ${MEMBER_FIRST_NAME} ${MEMBER_LAST_NAME}
    Page Should Contain    ${MEMBER_PROFESSION}

Mitgliedsdaten Bearbeiten
    Mit Gültigen Zugangsdaten Einloggen
    Standardmitglied Anlegen
    Mitglied Bearbeiten    ${MEMBER_NUMBER}    ${UPDATED_FIRST_NAME}    ${UPDATED_LAST_NAME}    ${UPDATED_PROFESSION}
    Wait Until Page Contains    Mitgliederliste
    Page Should Contain    ${UPDATED_FIRST_NAME}
    Page Should Contain    ${UPDATED_PROFESSION}


