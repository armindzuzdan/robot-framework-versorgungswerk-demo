*** Settings ***
Library    SeleniumLibrary
Resource   variables.robot

*** Keywords ***
Browser Öffnen
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0
    Set Selenium Timeout    5 seconds
    Testdaten Zurücksetzen

Browser Schließen
    Close Browser

Testdaten Zurücksetzen
    Go To    ${BASE_URL}/test/reset
    Wait Until Page Contains Element    id:login-form

Login-Seite Öffnen
    Go To    ${BASE_URL}/login
    Wait Until Page Contains Element    id:login-form

Mit Gültigen Zugangsdaten Einloggen
    Login-Seite Öffnen
    Input Text    id:username    ${USERNAME}
    Input Password    id:password    ${PASSWORD}
    Click Button    id:login-button
    Wait Until Page Contains    Mitglied anlegen

Mit Zugangsdaten Einloggen
    [Arguments]    ${username}    ${password}
    Login-Seite Öffnen
    Input Text    id:username    ${username}
    Input Password    id:password    ${password}
    Click Button    id:login-button

Mitglied Anlegen
    [Arguments]    ${first_name}    ${last_name}    ${profession}    ${member_number}
    Go To    ${BASE_URL}/members
    Wait Until Page Contains Element    id:create-member-form
    Input Text    id:first_name    ${first_name}
    Input Text    id:last_name    ${last_name}
    Input Text    id:profession    ${profession}
    Input Text    id:member_number    ${member_number}
    Click Button    id:create-member-button

Standardmitglied Anlegen
    Mitglied Anlegen    ${MEMBER_FIRST_NAME}    ${MEMBER_LAST_NAME}    ${MEMBER_PROFESSION}    ${MEMBER_NUMBER}
    Wait Until Page Contains    Mitglied wurde angelegt.

Mitglied Ohne Pflichtfelder Absenden
    Go To    ${BASE_URL}/members
    Wait Until Page Contains Element    id:create-member-form
    Click Button    id:create-member-button

Mitglied Suchen
    [Arguments]    ${member_number}
    Go To    ${BASE_URL}/members
    Wait Until Page Contains Element    id:search-member-form
    Input Text    id:search_member_number    ${member_number}
    Click Button    id:search-member-button

Mitglied Bearbeiten
    [Arguments]    ${member_number}    ${first_name}    ${last_name}    ${profession}
    Go To    ${BASE_URL}/members/${member_number}/edit
    Wait Until Page Contains Element    id:edit-member-form
    Clear Element Text    id:first_name
    Input Text    id:first_name    ${first_name}
    Clear Element Text    id:last_name
    Input Text    id:last_name    ${last_name}
    Clear Element Text    id:profession
    Input Text    id:profession    ${profession}
    Click Button    id:save-member-button

Beitrag Erfassen
    [Arguments]    ${member_number}    ${amount}    ${month}    ${payment_status}
    Go To    ${BASE_URL}/contributions
    Wait Until Page Contains Element    id:create-contribution-form
    Input Text    id:member_number    ${member_number}
    Input Text    id:amount    ${amount}
    Input Text    id:month    ${month}
    Select From List By Value    id:payment_status    ${payment_status}
    Click Button    id:create-contribution-button

Zahlungsstatus Ändern
    [Arguments]    ${contribution_id}    ${payment_status}
    Go To    ${BASE_URL}/contributions
    Wait Until Page Contains Element    id:status-${contribution_id}
    Select From List By Value    id:status-${contribution_id}    ${payment_status}
    Click Button    id:update-status-${contribution_id}
