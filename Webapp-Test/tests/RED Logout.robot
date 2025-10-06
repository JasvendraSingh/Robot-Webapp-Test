*** Settings ***
Library    SeleniumLibrary
Resource    resources/RED.resource
Library    DataDriver    resources/passUserData.csv
Test Setup    Browse
Test Teardown    Close Browser
Test Template    outfun

*** Variables ***
${out_page}    https://www.saucedemo.com/ 

*** Test Cases ***
Logout Check       Default    UserData
    
*** Keywords ***
outfun
     [Arguments]    ${username}    ${pass}
    usern    ${username}
    pwd    ${pass}
    button
    Click Button    id=react-burger-menu-btn    
    Sleep    .5s   
    Click Element    id=logout_sidebar_link    
    ${act_url}=    Get Location
    Should Be Equal    ${act_url}    ${out_page} 
    Sleep    1s   
    Run Keyword If Any Tests Failed    Capture Page Screenshot