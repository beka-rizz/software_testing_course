*** Settings ***
Resource    ./resources/resources.robot

*** Test Cases ***

Open Kaspi Gold Page Navigation
    Open Browser To Kaspi
    Navigate To Open Kaspi Gold
    Sleep    2s
    Page Should Contain Element    ${qr_to_app}

Close Browser
    Close All Browsers

Kaspi Pay Login Page
    Open Browser To Kaspi
    Navigate To Kaspi Pay Login Page
    Sleep     2s
    Page Should Contain Element    ${sign_in_button}