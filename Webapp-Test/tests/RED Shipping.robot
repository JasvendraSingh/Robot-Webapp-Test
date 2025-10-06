*** Settings ***
Library          SeleniumLibrary
Library          DataDriver      resources/shippingUserData.csv
Resource         resources/RED.resource
Test Setup       Browse
Test Teardown    Close Browser
Test Template    ship

*** Variables ***
${first_name}    John
${last_name}     Doe
${zip_code}      246463
${exp_msg}    Your order has been dispatched, and will arrive just as fast as the pony can get there!

*** Test Cases ***
Shipping Page Test    Default    UserData
    
*** Keywords ***
ship
    [Arguments]    ${username}    ${pass}
        usern    ${username}
        pwd    ${pass}
        button

    Set Tags    1.Go to Checkout Page
        Click Button    id=add-to-cart-sauce-labs-backpack    
        Click Button    id=add-to-cart-sauce-labs-bike-light
        Click Element    css=.shopping_cart_link    
        Click Button    id=checkout
        Location Should Be    https://www.saucedemo.com/checkout-step-one.html        

    Set Tags    2.Fill Details
        Input Text    id=first-name    ${first_name}                 
        Input Text    id=last-name    ${last_name}         
        Input Text    id=postal-code    ${zip_code}

    Set Tags     3.Get Shipping Details
        Click Button    id=continue    
        Location Should Be    https://www.saucedemo.com/checkout-step-two.html  

    Set Tags    4.Get Final Shipping Page
        Click Button    id=finish    
        Location Should Be    https://www.saucedemo.com/checkout-complete.html       

    Set Tags    5.Hit Back Home
        Click Button    id=back-to-products        
        Location Should Be    https://www.saucedemo.com/inventory.html    
            Sleep    1s    
            