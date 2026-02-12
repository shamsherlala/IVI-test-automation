*** Settings ***
Library    Browser
Resource    common_keywords.robot

*** Keywords ***
Open Climate Control
    Click And Wait    id=climate-button
    Verify Element Visible    h2

Set Temperature
    [Arguments]    ${temp}
    Fill Text    id=temperature    ${temp}

Set Fan Speed
    [Arguments]    ${speed}
    Click    xpath=//button[@data-fan-speed='${speed}']

Verify Climate Updated
    Verify Element Visible    id=climate-status