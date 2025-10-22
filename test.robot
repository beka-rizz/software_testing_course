*** Settings ***
Library    SeleniumLibrary
Variables    ./locators.py
Variables    ./test_data.py

*** Test Cases ***
Add Product To Cart And Verify
    Open Browser    ${base_url}    ${browser}
    Maximize Browser Window
    Wait Until Page Contains Element    ${product_link}    10s
    Sleep    1s
    Click Element    ${product_link}

    Wait Until Page Contains Element    ${add_to_cart_btn}   10s
    Sleep    1s
    Click Element    ${add_to_cart_btn}

    Handle Alert    action=ACCEPT    timeout=10s
    Sleep    1s
    Click Element    ${cart_link}
    Sleep    2s
    Wait Until Page Contains Element    ${expected_element}    10s

    Close Browser