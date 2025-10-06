*** Settings ***
Library          SeleniumLibrary
Library          DataDriver    resources/passUserData.csv
Resource         resources/RED.resource
Test Setup       Browse
Test Teardown    Close Browser
Test Template    footer   

*** Variables ***
${foot_text}    © 2025 Sauce Labs. All Rights Reserved. Terms of Service | Privacy Policy
${Footer}    class=footer
${X}    https://x.com/saucelabs?mx=2
${FB}    https://www.facebook.com/saucelabs
${Ln}    https://www.linkedin.com/company/sauce-labs/

*** Test Cases ***
Footer Test     Default      UserData        

*** Keywords ***
footer
     [Arguments]    ${username}    ${pass}
        usern    ${username}
        pwd    ${pass}
        button    

    Set Tags    1.Footer Visibility
        Element Should Be Visible    ${Footer}    
        Sleep    .5s      

    Set Tags    2.Footer Text
        Page Should Contain    ${foot_text}

    Set Tags    3.Twitter
        Click Element    xpath=//a[contains(text(),'Twitter')] 
            ${handles}=    Get Window Handles    
            Switch Window    ${handles}[2]
                ${X_url}=    Get Location
                Should Be Equal    ${X_url}    ${X}
            Switch Window    ${handles}[1] 

     Set Tags    4.Facebook
        Click Element   css=.social_facebook > a
            ${handles}=    Get Window Handles    
            Switch Window    ${handles}[3]
                ${FB_url}=    Get Location
                Should Be Equal    ${FB_url}    ${FB}
            Switch Window    ${handles}[1]   

     Set Tags      5.Linkedin
        Click Element   css=*[data-test="social-linkedin"]
            ${handles}=    Get Window Handles    
            Switch Window    ${handles}[4]
                ${LN_url}=    Get Location
                Should Be Equal    ${LN_url}    ${Ln}