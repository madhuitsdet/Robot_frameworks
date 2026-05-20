*** Settings ***
Documentation   To validate the login form      #this is used to decribe what we want to achive with this test
Library     SeleniumLibrary
Library    XML
Test Teardown   close the browser       #this teardown keyword execute only after every test case completed. for closing the browser you can directly give Close Browser keywork here it will directly execute it


*** Variables ***
${URL}   https://rahulshettyacademy.com/loginpagePractise/
${browser}   Chrome
${error_massage}    //div[@class="alert alert-danger col-md-12"]        #these are global veriables we can access anywhere

*** Test Cases ***
Test_Case_1
    Log To Console    Madhu_first_robot_project
    Open the url
    fill the login detailes
    wait untile the error msg to display
    validate the error msg ia correct


*** Keywords ***
Open the url
    Create Webdriver    ${browser}
    Go To    ${URL}
    Maximize Browser Window
    Sleep    2
"""
make sure robot frameworks only support ID CSS_SELECTOR and XPATH
for id you can put like id: if not give also it will treat as id
"""
fill the login detailes
    Input Text    id:username    rahulshettyacademy       # this input text show this in logs file
    Input Password    id:password    Learning@830$3mK2a     # this inpur password it won't show the password in logs if you want to show you can use input text for password also
    Click Element   signInBtn       # here I have used ID but not provided id:signInBtn but still it got worked

wait untile the error msg to display
    Wait Until Element Is Visible   ${error_massage}    10

    
validate the error msg is correct
    ${error_msg}=    Get Text    ${error_massage}
    Log To Console    ${error_msg}
    Should Be Equal As Strings      ${error_msg}      Incorrect username/password.   #for string validation we should be give actual and expected two arguments like this
    # if we want to compare the expected string with actual string instead of above method we can use this below keyward that will collect values and compare it with actual values provides
    Element Text Should Be    ${error_massage}    Incorrect username/password.      #this single line code will do take value and validate
    Log To Console    login failed

close the browser
    Close Browser

    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    Sleep    3
