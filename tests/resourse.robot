*** Settings ***
Documentation   resource file with reusable keywords and variables
...     this system specific keyworkds created here form our own domain specific language.
...     Than utilize keyworkds provided by the imported SeleniumLibrary
# by using three dots initially it will consider as a same line or you can right in on single line also

Library     SeleniumLibrary

*** Variables ***
#this is commonly used variable robot first check this varible in mail file if not found there it will search here in this resourece file and there variables are globale variables
${URL}   https://rahulshettyacademy.com/loginpagePractise/
${browser}      Firefox
#${usarname}     rahulshettyacademy
#${invalid_password}    Learning@830$3mK2a
#${valid_password}     Learning@830$3mK2

*** Keywords ***
#what ever the keyworks or thing are same for every test case we can give in this resource file it will be reusable and common for every test case
Open the url
    Create Webdriver    ${browser}
    Go To    ${URL}
    Maximize Browser Window
    Sleep    2

close the browser
    Close Browser
