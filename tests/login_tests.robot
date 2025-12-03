*** Settings ***
Documentation    Test Suite for SauceDemo Login Functionality
...              This test suite covers various login scenarios including:
...              - Successful login with valid credentials
...              - Failed login attempts with invalid credentials
...              - Login with empty fields
...              - Login with locked user account

Library          SeleniumLibrary
Resource         ../resources/keywords/login_keywords.robot
Resource         ../resources/page_objects/login_page.robot
Resource         ../config/settings.robot

Suite Setup      Log    Starting Login Test Suite    console=True
Suite Teardown   Log    Login Test Suite Completed    console=True
Test Setup       Open Login Page
Test Teardown    Close Browser Session

*** Test Cases ***
TC001 - Successful Login With Valid Credentials
    [Documentation]    Verify that user can login successfully with valid username and password
    [Tags]    smoke    positive    login
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Login Success

TC002 - Login With Invalid Username
    [Documentation]    Verify that login fails with invalid username and valid password
    [Tags]    negative    login
    Login With Credentials    ${INVALID_USERNAME}    ${VALID_PASSWORD}
    Verify Error Message    ${ERROR_INVALID_CREDENTIALS}

TC003 - Login With Invalid Password
    [Documentation]    Verify that login fails with valid username and invalid password
    [Tags]    negative    login
    Login With Credentials    ${VALID_USERNAME}    ${INVALID_PASSWORD}
    Verify Error Message    ${ERROR_INVALID_CREDENTIALS}

TC004 - Login With Empty Username
    [Documentation]    Verify that login fails when username field is empty
    [Tags]    negative    login    validation
    Login With Credentials    ${EMPTY}    ${VALID_PASSWORD}
    Verify Error Message    ${ERROR_USERNAME_REQUIRED}

TC005 - Login With Empty Password
    [Documentation]    Verify that login fails when password field is empty
    [Tags]    negative    login    validation
    Login With Credentials    ${VALID_USERNAME}    ${EMPTY}
    Verify Error Message    ${ERROR_PASSWORD_REQUIRED}

TC006 - Login With Locked User Account
    [Documentation]    Verify that login fails for locked out user
    [Tags]    negative    login    locked
    Login With Credentials    ${LOCKED_USERNAME}    ${LOCKED_PASSWORD}
    Verify Error Message    ${ERROR_LOCKED_USER}
