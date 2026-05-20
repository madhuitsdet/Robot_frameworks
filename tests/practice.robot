*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}      https://rahulshettyacademy.com/loginpagePractise/

*** Test Cases ***
Test_Case_1
    Open the login page
    Enter the crads 

*** Keywords ***
Open the login page
    Open Browser    ${url}      Chrome
    Maximize Browser Window
    ${title}    Get Title
    Log To Console    ${title}
    Sleep    3
#    Wait Until Page Contains    form[id="login-form"]     5s
    
Enter the crads
    Input Text    //input[@name="username"]    rahulshettyacademy    
    Input Password    //input[@name="password"]    Learning@830$3mK2
    Click Element    //span[text()='Admin']
    Sleep    3
    Click Element    input[id="terms"]
    Click Button    input[type="submit"]

