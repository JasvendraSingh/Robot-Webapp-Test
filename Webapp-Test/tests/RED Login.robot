*** Settings ***
Library             SeleniumLibrary
Library             DataDriver    resources/userdata.csv
Resource            resources/RED.resource
Test Setup          Browse
Test Teardown       Close Browser

*** Test Cases ***
Valid Login        Default    UserData
    [Template]    logsys
    
Invalid Login pass     Default    UserData
    [Template]    Invalid-log
        
Invalid Login user
    logsys    ${wrong_user}    ${pass}
    
Invalid Login both
    logsys    ${wrong_user}    ${wrong_pass}
    
*** Keywords ***
logsys
    [Arguments]    ${username}    ${pass}
    usern    ${username}
    pwd    ${pass}
    button
    ${act_url}=    Get Location
    Should Be Equal    ${act_url}    ${des_url}    
  
invalid-log
    [Arguments]    ${username}    ${wrong_pass}
    usern    ${username}
    pwd    ${wrong_pass}
    button
    ${act_url}=    Get Location
    Should Be Equal    ${act_url}    ${des_url}