*** Settings ***
Documentation    Radio Feature Tests
Resource    ../resources/keywords/common_keywords.robot
Resource    ../resources/keywords/radio_keywords.robot
Resource    ../resources/variables/common_variables.robot

Suite Setup       Open IVI System
Suite Teardown    Close IVI System

*** Test Cases ***
TC101: Tune To FM Station
    [Tags]    Radio    Smoke    Priority-High
    [Documentation]    Verify user can tune to FM radio station
    
    ${data}=    Load Test Data
    ${station}=    Set Variable    ${data}[radio][fm_stations][0]
    
    Log Test Info    Tuning to ${station}[name]
    Open Radio
    Tune To Frequency    ${station}[frequency]
    Verify Station Playing    ${station}[name]
    Navigate To Home Screen

TC102: Switch Between FM Stations
    [Tags]    Radio    Regression
    [Documentation]    Verify switching between multiple FM stations
    
    ${data}=    Load Test Data
    
    Open Radio
    
    FOR    ${station}    IN    @{data}[radio][fm_stations]
        Log Test Info    Testing station: ${station}[name]
        Tune To Frequency    ${station}[frequency]
        Verify Station Playing    ${station}[name]
        Sleep    1s
    END
    
    Navigate To Home Screen

TC103: Tune To AM Station
    [Tags]    Radio    Regression
    [Documentation]    Verify user can tune to AM radio station
    
    ${data}=    Load Test Data
    ${station}=    Set Variable    ${data}[radio][am_stations][0]
    
    Open Radio
    Tune To Frequency    ${station}[frequency]
    Verify Station Playing    ${station}[name]
    Navigate To Home Screen