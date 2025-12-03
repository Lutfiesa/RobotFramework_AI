*** Settings ***
Documentation    Global configuration settings for Robot Framework tests
Library          SeleniumLibrary

*** Variables ***
# Application URLs
${BASE_URL}              https://www.saucedemo.com
${LOGIN_URL}             ${BASE_URL}/

# Browser Settings
${BROWSER}               Chrome
${HEADLESS}              False
${IMPLICIT_WAIT}         10s
${EXPLICIT_WAIT}         20s

# Valid Test Credentials
${VALID_USERNAME}        standard_user
${VALID_PASSWORD}        secret_sauce

# Invalid Test Credentials
${INVALID_USERNAME}      invalid_user
${INVALID_PASSWORD}      invalid_pass

# Locked User Credentials
${LOCKED_USERNAME}       locked_out_user
${LOCKED_PASSWORD}       secret_sauce

# Screen Resolution
${WINDOW_WIDTH}          1920
${WINDOW_HEIGHT}         1080
