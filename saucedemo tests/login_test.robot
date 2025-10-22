*** Settings ***
Library           SeleniumLibrary

Variables         ./resources/test_data.py
Variables         ./resources/locators.py

Suite Teardown    Close Browser

*** Keywords ***
Open Browser To SauceDemo
    Open Browser    ${base_url}    ${browser}
    Maximize Browser Window
    Sleep     1s
    Wait Until Page Contains Element    ${username_field}    10s

Close Browser
    Close All Browsers

Login To SauceDemo
    Open Browser To SauceDemo
    Input Text    ${username_field}    ${username}
    Sleep     1s
    Input Text    ${password_field}    ${password}
    Sleep     1s
    Click Button  ${login_button}

*** Test Cases ***

Login With Valid Credentials
    Login To SauceDemo
    Sleep     1s
    Page Should Contain Element    ${inventory_page}     10s

Add To Cart And Verify In Cart
    Login To SauceDemo

    Wait Until Element Is Visible    xpath=//button[@data-test='add-to-cart-sauce-labs-backpack']    10s
    Scroll Element Into View    xpath=//button[@data-test='add-to-cart-sauce-labs-backpack']
    Click Button    xpath=//button[@data-test='add-to-cart-sauce-labs-backpack']
    Sleep    2s

    # Verify button changed to "Remove" to confirm add worked
    Wait Until Element Is Visible    xpath=//button[@data-test='remove-sauce-labs-backpack']    10s

    # Now go to cart
    Scroll Element Into View    class=shopping_cart_link
    Click Element    class=shopping_cart_link
    Sleep    2s

    # Wait for cart page
    Wait Until Page Contains Element    xpath=//div[@class='cart_item']    10s
    Capture Page Screenshot

    ${product_name}=    Get Text    xpath=//div[@class='inventory_item_name']
    Log To Console    Product in cart: ${product_name}
    Should Contain    ${product_name}    Sauce Labs
    Close All Browsers

