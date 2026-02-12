*** Settings ***
Library    Browser
Resource    common_keywords.robot

*** Keywords ***
Open Radio
    Click And Wait    id=radio-button
    Verify Element Visible    h2

Tune To Frequency
    [Arguments]    ${frequency}
    Fill Text    id=frequency    ${frequency}
    Click And Wait    id=tune-btn

Verify Station Playing
    [Arguments]    ${station_name}
    ${displayed}=    Get Text    id=station-name
    Should Be Equal    ${displayed}    ${station_name}

Change Volume
    [Arguments]    ${level}
    Click    xpath=//button[@data-volume='${level}']