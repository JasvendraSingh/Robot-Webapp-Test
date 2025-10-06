*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}              https://www.saucedemo.com/
${pass}             secret_sauce
${des_url}          https://www.saucedemo.com/inventory.html  
${wrong_user}       wrong user
${wrong_pass}       saucy_secrets 
@{browsers}             gc        

*** Keywords ***
Browse 
   FOR    ${browser}    IN    @{browsers}    
        Open Browser    ${url}        ${browser}  
   END

usern
    [Arguments]    ${username}
    Input Text    id=user-name    ${username}

pwd
    [Arguments]    ${password}
    Input Password    id=password    ${password}

button
    Click Button    id=login-button
    Sleep    .5s  