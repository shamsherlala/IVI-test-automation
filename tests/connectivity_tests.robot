*** Settings ***
Documentation    Bluetooth and Connectivity Tests
Resource    ../resources/keywords/common_keywords.robot
Resource    ../resources/variables/common_variables.robot
Library    Browser

Suite Setup       Open IVI System
Suite Teardown    Close IVI System

*** Test Cases ***
TC301: Pair Bluetooth Device
    [Tags]    Bluetooth    Smoke    Priority-Medium
    [Documentation]    Verify Bluetooth device pairing
    
    ${data}=    Load Test Data
    ${device}=    Set Variable    ${data}[bluetooth][devices][0]
    
    Log Test Info    Pairing with ${device}[name]
    Click And Wait    id=bluetooth-button
    Click And Wait    id=scan-btn
    Click    xpath=//div[text()='${device}[name]']
    Verify Element Visible    id=paired-status
    ${status}=    Get Text    id=paired-status
    Should Be Equal    ${status}    Connected
    Navigate To Home Screen