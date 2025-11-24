*** Settings ***
Library    SeleniumLibrary
Variables   ./locators.py
Variables   ./test_data.py

*** Keywords ***
Open Browser To Kaspi
    Open Browser    ${base_url}    ${browser}
    Maximize Browser Window

Navigate To Open Kaspi Gold
    Wait Until Element Is Visible    ${for_clients_link}    10s
    Mouse Over    ${for_clients_link}
    Sleep    1s
    Wait Until Element Is Visible    ${kaspi_gold_button}    10s
    Click Element    ${kaspi_gold_button}
    Sleep    1s
    Click Button     ${open_kaspi_gold_button}

Navigate to Kaspi Pay Login Page
    Wait Until Element Is Visible    ${connect_button}    10s
    Click Element    ${connect_button}
    Sleep     1s
    Wait Until Element Is Visible    ${login_button}    10s
    Sleep     1s
    Click Element    ${login_button}