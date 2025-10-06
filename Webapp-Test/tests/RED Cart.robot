*** Settings ***
Library          SeleniumLibrary
Library          DataDriver    resources/passUserData.csv
Resource         resources/RED.resource
Test Setup       Browse
Test Teardown    Close Browser
Test Template    cart

*** Test Cases ***
Shopping Cart Tests    Default    UserData

*** Keywords ***
cart
     [Arguments]    ${username}    ${pass}
        usern    ${username}
        pwd    ${pass}
        button

     Set Tags    1.Add to Cart
        Click Button    id=add-to-cart-sauce-labs-backpack    
        Element Should Be Visible    css=.shopping_cart_badge    

     Set Tags    2.Remove instead of 'Add to Cart'
        Element Should Be Enabled    id=remove-sauce-labs-backpack   

     Set Tags    3.Full Product View
          Click Element    css=.inventory_item_name
          Location Should Be    https://www.saucedemo.com/inventory-item.html?id=4
          Sleep    .5s        
          Click Button    id=back-to-products    

     Set Tags    4.See Items in Cart
          Click Element    css=.shopping_cart_link   
          Location Should Be    https://www.saucedemo.com/cart.html    
          Sleep    .5s

     Set Tags    5.Remove from Cart
          Click Button    id=remove-sauce-labs-backpack         
          Element Should Not Be Visible    id=remove-sauce-labs-backpack    
          Sleep    .5s    

     Set Tags    6.Return to Products page
          Click Button    id=continue-shopping    
          Location Should Be    https://www.saucedemo.com/inventory.html    

     Set Tags    7.Go to Checkout page
         Click Element    css=.shopping_cart_link    
         Click Button    id=checkout    
         Location Should Be    https://www.saucedemo.com/checkout-step-one.html