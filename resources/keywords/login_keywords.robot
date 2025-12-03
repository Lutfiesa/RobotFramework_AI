*** Settings ***
Documentation    Reusable keywords for login functionality
Library          SeleniumLibrary
Resource         ../page_objects/login_page.robot
Resource         ../../config/settings.robot

*** Keywords ***
Open Login Page
    [Documentation]    Opens the SauceDemo login page in browser
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    ${USERNAME_FIELD}    ${EXPLICIT_WAIT}

Input Username
    [Documentation]    Enters username into the username field
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${USERNAME_FIELD}    ${IMPLICIT_WAIT}
    Clear Element Text    ${USERNAME_FIELD}
    Input Text    ${USERNAME_FIELD}    ${username}

Input Password
    [Documentation]    Enters password into the password field
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${PASSWORD_FIELD}    ${IMPLICIT_WAIT}
    Clear Element Text    ${PASSWORD_FIELD}
    Input Text    ${PASSWORD_FIELD}    ${password}

Click Login Button
    [Documentation]    Clicks the login button
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    ${IMPLICIT_WAIT}
    Click Button    ${LOGIN_BUTTON}

Verify Login Success
    [Documentation]    Verifies that login was successful by checking products page
    Wait Until Page Contains Element    ${PRODUCTS_TITLE}    ${EXPLICIT_WAIT}
    Wait Until Element Is Visible    ${INVENTORY_CONTAINER}    ${EXPLICIT_WAIT}
    Page Should Contain Element    ${PRODUCTS_TITLE}
    Location Should Be    ${BASE_URL}/inventory.html

Verify Error Message
    [Documentation]    Verifies that specific error message is displayed
    [Arguments]    ${expected_error}
    Wait Until Element Is Visible    ${ERROR_MESSAGE}    ${EXPLICIT_WAIT}
    Element Text Should Be    ${ERROR_MESSAGE}    ${expected_error}

Login With Credentials
    [Documentation]    Complete login flow with provided credentials
    [Arguments]    ${username}    ${password}
    Input Username    ${username}
    Input Password    ${password}
    Click Login Button

Close Browser Session
    [Documentation]    Closes all browser windows
    Close All Browsers
