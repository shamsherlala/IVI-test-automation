*** Settings ***
Documentation    Climate Control Tests
Resource    ../resources/keywords/common_keywords.robot
Resource    ../resources/keywords/climate_keywords.robot
Resource    ../resources/variables/common_variables.robot

Suite Setup       Open IVI System
Suite Teardown    Close IVI System

*** Test Cases ***
TC201: Set Temperature To 22 Degrees
    [Tags]    Climate    Smoke    Priority-High
    [Documentation]    Verify climate temperature adjustment
    
    Log Test Info    Setting temperature to 22°C
    Open Climate Control
    Set Temperature    22
    Set Fan Speed    2
    Verify Climate Updated
    Navigate To Home Screen

TC202: Test All Climate Scenarios
    [Tags]    Climate    Regression
    [Documentation]    Test multiple climate configurations
    
    ${data}=    Load Test Data
    
    FOR    ${scenario}    IN    @{data}[climate][test_scenarios]
        Log Test Info    Temp: ${scenario}[temperature], Fan: ${scenario}[fan_speed]
        Open Climate Control
        Set Temperature    ${scenario}[temperature]
        Set Fan Speed      ${scenario}[fan_speed]
        Verify Climate Updated
        Navigate To Home Screen
    END