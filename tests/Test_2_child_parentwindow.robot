*** Settings ***
Documentation   To validate the login form      #this is used to decribe what we want to achive with this test
Library     SeleniumLibrary
Library     Collections             #collections library will used to append the elements into a list
Library    String
Test Setup      Open the url    # Make sure you have to give two tab sapces.and this open the url is common for every time so we can give this keywork as Test setup this will be execute same for every test case.
Test Teardown   close the browser       #this teardown keyword execute only after every test case completed. for closing the browser you can directly give Close Browser keywork here it will directly execute it
Resource        resourse.robot

*** Variables ***


*** Test Cases ***
Test_case_1
    Validate child window functions
    fill the login detailes     ${email}     ${valid_password}


*** Keywords ***
Validate child window functions
    Click Element    //a[@href="https://rahulshettyacademy.com/documents-request"]
    Switch Window   NEW         #thie NEW argument used to move the latest child window
    Wait Until Element Is Visible    //p[@class="im-para red"]//strong  10s
    ${word}=    Get Text    //p[@class="im-para red"]//strong       #this get test keyword used for capture the text from locator
    Log To Console    ${word}
    @{actual_word}=      Split String    ${word}     @      #this split string keywork used to split the string with at any of the char and make that values in list. we need to import string library for this
    ${email}=   Get From List    ${actual_word}    1    #this get from list keyword used to take required values from list and store in a variable
    Log To Console    ${email}
    Set Global Variable    ${email}     #set global variable keyword used to set the varibale into globale level so that we can access this variable any where.
    Switch Window   MAIN        # this MAIN keyword is used to switch back to original window



fill the login detailes
    [Arguments]     ${email}    ${valid_password}     #by giving the Argument we need to declare the deferent values for deferent test case so the same keywork will deferent values for deferent test cases like valid and invalid values etc.
    Input Text          id:username    ${email}      # this input text show this in logs file
    Input Password      id:password    ${valid_password}     # this inpur password it won't show the password in logs if you want to show you can use input text for password also
    Click Element       signInBtn






    Sleep    5

