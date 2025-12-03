*** Settings ***
Documentation    Page Object Model for SauceDemo Login Page
Library          SeleniumLibrary
Resource         ../../config/settings.robot

*** Variables ***
# Login Page Locators
${USERNAME_FIELD}        id=user-name
${PASSWORD_FIELD}        id=password
${LOGIN_BUTTON}          id=login-button
${ERROR_MESSAGE}         xpath=//h3[@data-test='error']
${ERROR_BUTTON}          xpath=//button[@class='error-button']

# Products Page Locators (after successful login)
${PRODUCTS_TITLE}        xpath=//span[@class='title' and text()='Products']
${INVENTORY_CONTAINER}   id=inventory_container

# Expected Error Messages
${ERROR_USERNAME_REQUIRED}    Epic sadface: Username is required
${ERROR_PASSWORD_REQUIRED}    Epic sadface: Password is required
${ERROR_INVALID_CREDENTIALS}  Epic sadface: Username and password do not match any user in this service
${ERROR_LOCKED_USER}          Epic sadface: Sorry, this user has been locked out.
