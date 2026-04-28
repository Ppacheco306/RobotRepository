*** Settings ***
Library          SeleniumLibrary

*** Variables ***
${Error_Message_Login}        css:.alert-danger

*** Keywords ***
Fill the login Form
    [Arguments]    ${user_name}    ${password}
    Wait Until Element Is Visible    id:username    timeout=10s
    Input Text        id:username    ${user_name}
    Input Password    id:password    ${password}
    Click Button      id:signInBtn

verify error message
    ${result}=    Get Text    ${Error_Message_Login}
    Should Be Equal As Strings    ${result}    Incorrect username/password.
    Element Text Should Be    ${Error_Message_Login}    Incorrect username/password.

Fill the Login Details and Login Form
    Input Text        id:username    rahulshettyacademy
    Input Password    id:password    Learning@830$3mK2
    Click Element     css:input[value='user']
    Wait Until Element Is Visible    css:.modal-content
    Click Element     okayBtn
    Wait Until Element Is Not Visible    css:.modal-content
    Select From List By Value    css:select.form-control    teach
    Select Checkbox    terms
    Checkbox Should Be Selected    terms