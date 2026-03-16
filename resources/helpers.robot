*** Keywords ***
Scroll To Element Center
    [Arguments]    ${locator}
    ${element}=    Get WebElement    ${locator}
    Execute Javascript    arguments[0].scrollIntoView({block:"center"});    ARGUMENTS    ${element}
    Sleep    0.2s
