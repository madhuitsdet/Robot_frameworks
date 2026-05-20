*** Settings ***
Documentation   To validate the login form      #this is used to decribe what we want to achive with this test
#libraries
Library     SeleniumLibrary
Library     Collections             #collections library will used to append the elements into a list
Library    DataDriver    file=data_resourse/data.csv    dialect=excel
Test Template       Test_case_1
#test data import etc
Test Setup      Open the url    # Make sure you have to give two tab sapces.and this open the url is common for every time so we can give this keywork as Test setup this will be execute same for every test case.
Test Teardown   close the browser       #this teardown keyword execute only after every test case completed. for closing the browser you can directly give Close Browser keywork here it will directly execute it
#resources from other class or methods
Resource        tests/resourse.robot      #this resourese file have all the common code that is same for all the test cases like login, username, password etc

*** Comments ***
for parameterize we need to import one template in library section and create the test case with muiltiple set data under the test case section
then movive the actual test case into keyword section then map the keywords into test case as Arguments then only it will work.

*** Variables ***
${error_massage}    //div[@class="alert alert-danger col-md-12"]        #these are global veriables we can access anywhere
${login_success}    //div[@class="container"]/a[contains(text(),'ProtoCommerce')]
${login_status_fail}    Incorrect username/password.
${login_status_pass}    ProtoCommerce Home
${phone_name}   Samsung Note 8

*** Test Cases ***
Login with different credentials    ${username}    ${password}    # ← ONLY ONE test case like this!
    # Usually completely EMPTY body — or just a comment
    # DataDriver will create many real tests from CSV rows
    # and call Test_case_1 with values from each rows

*** Keywords ***
Test_case_1
    [Arguments]     ${username}     ${password}
    fill the login detailes     ${username}     ${password}
    wait untile the expected element is visible     ${login_success}
    validate the login success or fail     ${login_success}     ${login_status_pass}
    Verify the titiles in the shop page
    selet to the cart   ${phone_name}

fill the login detailes
    [Arguments]     ${username}     ${password}     #by giving the Argument we need to declare the deferent values for deferent test case so the same keywork will deferent values for deferent test cases like valid and invalid values etc.
    Input Text          id:username    ${username}       # this input text show this in logs file
    Input Password      id:password    ${password}     # this inpur password it won't show the password in logs if you want to show you can use input text for password also
    Click Element       signInBtn       # here I have used ID but not provided id:signInBtn but still it got worked

wait untile the expected element is visible
    [Arguments]     ${element}
    Wait Until Element Is Visible   ${element}

validate the login success or fail
    [Arguments]     ${element}      ${expected_status}
    ${login_status}=    Get Text    ${element}
    Log To Console    ${login_status}
    Should Be Equal As Strings      ${login_status}     ${expected_status}   #for string validation we should be give actual and expected two arguments like this
    # if we want to compare the expected string with actual string instead of above method we can use this below keyward that will collect values and compare it with actual values provides
    Element Text Should Be    ${element}    ${expected_status}      timeout=5s      #this single line code will do take value and validate
    Log To Console    ${login_status}

Verify the titiles in the shop page
    #here @ indicates the list $ indicates the variable
    @{expectedList}=    Create List     iphone X    Samsung Note 8    Nokia Edge     Blackberry
    #Create List keyword is used to create list of element in a list variable
    @{cart_elements}=   Get WebElements    //h4[@class="card-title"]
    @{actualList}=  Create List
    #Note: we make sure when we create the new list we need to use @ but when we compare the list we need to give the $ so that robot won't this this is new list
    FOR     ${cart_element}     IN      @{cart_elements}
        Log To Console    ${cart_element.text}
        Append To List    ${actualList}     ${cart_element.text}
    END
    #to compare the expected list with actual list we ues the keyword called Lists Should Be Equal
    Lists Should Be Equal    ${expectedList}    ${actualList}

selet to the cart
    [Arguments]     ${phone_name}
    @{cart_elements}=   Get WebElements    //h4[@class="card-title"]
    FOR     ${cart_element}     IN      @{cart_elements}
        #Exit For Loop If --- this will check the condition if expected and actual is same it will exit the loop
        Exit For Loop If    "${cart_element.text}" == "${phone_name}"
    END
    Click Button    //a[contains(text(),'${phone_name}')]/ancestor::app-card[@class="col-lg-3 col-md-6 mb-3"]/descendant::button[@class="btn btn-info"]
    Click Element    //a[@class="nav-link btn btn-primary"]








    Sleep    5
