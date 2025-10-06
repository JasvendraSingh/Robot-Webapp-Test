*** Settings ***
Library          SeleniumLibrary
Library          DataDriver    resources/passUserData.csv
Resource         resources/RED.resource
Test Setup       Browse
Test Teardown    Close Browser
Test Template    product


*** Test Cases ***
Products Page     Default    UserData
      
*** Keywords ***
product
     [Arguments]    ${username}    ${pass}
        usern   ${username}
        pwd    ${pass}
        button

    Set Tags    1.Title Page
        Element Text Should Be    css=.title    Products

    Set Tags    2.Sort Options Visible
        Click Element    css=.product_sort_container
        Sleep    .5s
        Element Should Be Visible   css=.product_sort_container    

    Set Tags    3.Correct Titles
        Element Should Contain    css=#item_4_title_link > .inventory_item_name     Sauce Labs Backpack
        Element Should Contain    css=#item_0_title_link > .inventory_item_name     Sauce Labs Bike Light              
        Element Should Contain    css=#item_1_title_link > .inventory_item_name     Sauce Labs Bolt T-Shirt
        Element Should Contain    css=#item_5_title_link > .inventory_item_name     Sauce Labs Fleece Jacket
        Element Should Contain    css=#item_2_title_link > .inventory_item_name     Sauce Labs Onesie
        Element Should Contain    css=#item_3_title_link > .inventory_item_name     Test.allTheThings() T-Shirt (Red)

    Set Tags    4.Correct Images
        Element Attribute Value Should Be    css=#item_4_img_link > .inventory_item_img    src       https://www.saucedemo.com/static/media/sauce-backpack-1200x1500.0a0b85a3.jpg    
        Element Attribute Value Should Be    css=#item_0_img_link > .inventory_item_img    src       https://www.saucedemo.com/static/media/bike-light-1200x1500.37c843b0.jpg   
        Element Attribute Value Should Be    css=#item_1_img_link > .inventory_item_img    src       https://www.saucedemo.com/static/media/bolt-shirt-1200x1500.c2599ac5.jpg    
        Element Attribute Value Should Be    css=#item_5_img_link > .inventory_item_img    src       https://www.saucedemo.com/static/media/sauce-pullover-1200x1500.51d7ffaf.jpg    
        Element Attribute Value Should Be    css=#item_2_img_link > .inventory_item_img    src       https://www.saucedemo.com/static/media/red-onesie-1200x1500.2ec615b2.jpg    
        Element Attribute Value Should Be    css=#item_3_img_link > .inventory_item_img    src       https://www.saucedemo.com/static/media/red-tatt-1200x1500.30dadef4.jpg    

    Run Keyword If Any Tests Failed    Capture Page Screenshot