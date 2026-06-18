*** Settings ***
Library         SeleniumLibrary
Resource        ../keywords/RegisterPageKeywords.robot
Resource        ../keywords/OTPPageKeywords.robot
Variables       ../resources/config/config.yaml
Variables       ../resources/testdata/testdata.yaml
Suite Setup        Open Browser    ${baseUrl}    chrome
Suite Teardown     Close Browser

*** Test Cases ***
As a user, I want to register success with valid credential
    When user register to future skill platform
    ...    ${email}
    ...    ${firstname}
    ...    ${lastname}
    ...    ${phone}
    ...    ${password}
    ...    ${cfpassword}
    
    Then future skill should display OTP page and display message as "ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์"
    [Teardown]