*** Settings ***
Documentation     Tests für Beitragsverwaltung und Zahlungsstatus.
Resource          ../resources/keywords.robot
Test Setup        Browser Öffnen
Test Teardown     Browser Schließen

*** Test Cases ***
Beitrag Für Mitglied Erfassen
    Mit Gültigen Zugangsdaten Einloggen
    Standardmitglied Anlegen
    Beitrag Erfassen    ${MEMBER_NUMBER}    ${CONTRIBUTION_AMOUNT}    ${CONTRIBUTION_MONTH}    ${STATUS_OPEN}
    Wait Until Page Contains    Beitrag wurde erfasst.
    Page Should Contain    ${MEMBER_NUMBER}
    Page Should Contain    ${CONTRIBUTION_AMOUNT}
    Page Should Contain    ${STATUS_OPEN}

Zahlungsstatus Von Offen Auf Bezahlt Ändern
    Mit Gültigen Zugangsdaten Einloggen
    Standardmitglied Anlegen
    Beitrag Erfassen    ${MEMBER_NUMBER}    ${CONTRIBUTION_AMOUNT}    ${CONTRIBUTION_MONTH}    ${STATUS_OPEN}
    Zahlungsstatus Ändern    1    ${STATUS_PAID}
    Wait Until Page Contains    ${STATUS_PAID}
    Page Should Not Contain    >offen<
