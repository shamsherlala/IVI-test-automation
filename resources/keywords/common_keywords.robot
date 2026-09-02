*** Settings ***
Library    Browser
Library    Collections
Library    OperatingSystem

*** Keywords ***
Load Test Data
    ${yaml_content}=    Get File    ${DATA_FILE}
    ${data}=    Evaluate    __import__('yaml').safe_load('''${yaml_content}''')
    RETURN    ${data}

Open IVI System
    ${config}=    Load Test Data
    New Browser    ${config}[system][browser]    headless=True
    New Page       file://${EXECDIR}/${config}[system][base_url]
    Wait For Load State    networkidle

Close IVI System
    Close Browser

Navigate To Home Screen
    Click    id=main-menu-btn
    Wait For Load State    networkidle

Take Screenshot On Failure
    ${test_name}=    Set Variable    ${TEST_NAME}
    ${screenshot}=    Set Variable    ${test_name}_failure
    Take Screenshot    ${screenshot}

Log Test Info
    [Arguments]    ${message}
    Log    ========================================
    Log    ${message}
    Log    ========================================

Verify Element Visible
    [Arguments]    ${locator}    ${timeout}=${MEDIUM_WAIT}
    Wait For Elements State    ${locator}    visible    timeout=${timeout}

Click And Wait
    [Arguments]    ${locator}
    Click    ${locator}
    Sleep    ${SHORT_WAIT}
