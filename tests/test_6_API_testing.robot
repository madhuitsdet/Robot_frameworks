*** Settings ***
Library    RequestsLibrary          #this library used for API requests
Library     Collections             #this library is used for extracting the keywords for json data etc

*** Test Cases ***
Test_Case_1
    &{data}=    Create Dictionary       Name=Madhu      Phone=7730038541    place=Hyderabad
    Log To Console    ${data}
    Dictionary Should Contain Key    ${data}    Name    #this keyword is used to validate if key is present or not
    ${phone}=   Get From Dictionary     ${data}    Phone   #this will extract the values for phone from the dictionary
    Log     ${phone}