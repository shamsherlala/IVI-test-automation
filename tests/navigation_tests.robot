*** Settings ***
Documentation    Navigation Feature Tests
Resource    ../resources/keywords/common_keywords.robot
Resource    ../resources/keywords/navigation_keywords.robot
Resource    ../resources/variables/common_variables.robot

Suite Setup       Open IVI System
Suite Teardown    Close IVI System

*** Test Cases ***
TC001: Navigate To Home Address
    [Tags]    Navigation    Smoke    Priority-High
    [Documentation]    Verify user can navigate to home address
    
    Log Test Info    Testing navigation to home
    ${data}=    Load Test Data
    ${home}=    Set Variable    ${data}[navigation][destinations][0]
    
    Open Navigation
    Enter Destination    ${home}[address]
    Verify Route Calculated
    Navigate To Home Screen

TC002: Navigate To Work Address
    [Tags]    Navigation    Regression
    [Documentation]    Verify user can navigate to work address
    
    ${data}=    Load Test Data
    ${work}=    Set Variable    ${data}[navigation][destinations][1]
    
    Open Navigation
    Enter Destination    ${work}[address]
    Verify Route Calculated
    Navigate To Home Screen

TC003: Navigate To Multiple Destinations
    [Tags]    Navigation    Regression
    [Documentation]    Verify multiple consecutive navigations
    
    ${data}=    Load Test Data
    
    FOR    ${dest}    IN    @{data}[navigation][destinations]
        Log Test Info    Navigating to: ${dest}[name]
        Open Navigation
        Enter Destination    ${dest}[address]
        Verify Route Calculated
        Navigate To Home Screen
    END