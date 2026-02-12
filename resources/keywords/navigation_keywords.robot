*** Settings ***
Library    Browser
Resource    common_keywords.robot

*** Keywords ***
Open Navigation
    Click And Wait    id=nav-button
    Verify Element Visible    h2

Enter Destination
    [Arguments]    ${destination}
    Fill Text    id=destination    ${destination}
    Click And Wait    id=search-btn

Verify Route Calculated
    Verify Element Visible    id=route-info
    ${route_text}=    Get Text    id=route-info
    Should Contain    ${route_text}    min

Clear Navigation
    Click    id=clear-btn