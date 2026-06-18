*** Settings ***
Library         SeleniumLibrary
Resource        CommonKeywords.robot

*** Keywords ***
user register to future skill platform
    [Arguments]    ${email}    ${firstname}    ${lastname}    ${phone}    ${password}    ${cfpassword}

    CommonKeywords.Wait until element is ready then click element     xpath=//button[text()="สมัครสมาชิก"]
    CommonKeywords.Wait until element is ready then input text        name=email            ${email}
    CommonKeywords.Wait until element is ready then input text        name=firstName         ${firstname}
    CommonKeywords.Wait until element is ready then input text        name=lastName         ${lastname}
    CommonKeywords.Wait until element is ready then input text        name=phoneNumber         ${phone}
    CommonKeywords.Wait until element is ready then input text        name=newPassword         ${password}
    CommonKeywords.Wait until element is ready then input text        name=confirmPassword         ${cfpassword}
    CommonKeywords.Wait until element is ready then click element     name=consent
    CommonKeywords.Wait until element is ready then click element     xpath=//button[@type="submit" and text()="สมัครสมาชิก"]