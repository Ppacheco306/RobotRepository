*** Settings ***
Documentation    Recursos generales y configuraciones base
Library          SeleniumLibrary

*** Variables ***
${user_name}           rahulshettyacademy
${invalid_password}    12345678
${valid_password}      learning

*** Keywords ***
open the browser with the Mortgage payment url
    Create Webdriver    Chrome
    Maximize Browser Window
    Go To    https://rahulshettyacademy.com/loginpagePractise/

Close Browser Session
    Close All Browsers