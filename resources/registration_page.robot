*** Settings ***
Library    SeleniumLibrary
Resource    ../testdata/environment.robot
Resource    ../testdata/registration_variables.robot
Resource    ./helpers.robot

*** Variables ***
${FIRST_NAME_INPUT}         id=firstName
${LAST_NAME_INPUT}          id=lastName
${EMAIL_INPUT}              id=userEmail
${GENDER_GROUP}             gender
${GENDER_MALE}              Male
${GENDER_FEMALE}            Female
${GENDER_OTHER}             Other
${MOBILE_NUMBER_INPUT}      id=userNumber
${BIRTH_DATE_INPUT}         id=dateOfBirthInput
${DATEPICKER_CONTAINER}     css=.react-datepicker__month-container
${YEAR_SELECT}              css=.react-datepicker__year-select
${MONTH_SELECT}             css=.react-datepicker__month-select
${SUBJECT_INPUT}            id=subjectsInput
${SUBJECT_MATHS}            Maths
${SUBJECT_BIOLOGY}          Biology
${SUBJECT_CHEMISTRY}        Chemistry
${SUBJECT_PHYSICS}          Physics
${HOBBY_SPORTS_CHECKBOX}    id=hobbies-checkbox-1
${HOBBY_SPORTS_LABEL}       Sports
${HOBBY_READING_CHECKBOX}   id=hobbies-checkbox-2
${HOBBY_READING_LABEL}      Reading
${HOBBY_MUSIC_CHECKBOX}     id=hobbies-checkbox-3
${HOBBY_MUSIC_LABEL}        Music
${PICTURE_INPUT}            id=uploadPicture
${CURRENT_ADDRESS_INPUT}    id=currentAddress
${STATE_INPUT}              id=react-select-3-input
${CITY_INPUT}               id=react-select-4-input
${SUBMIT_BUTTON}            id=submit
${SUCCESS_MODAL}            id=example-modal-sizes-title-lg
${CLOSE_MODAL_BUTTON}       id=closeLargeModal

*** Keywords ***
Open Registration Form
    Open Browser    ${WEB_URL}    ${WEB_BROWSER}
    Maximize Browser Window

Input And Verify First Name
    [Arguments]    ${first_name}
    Input Text    ${FIRST_NAME_INPUT}    ${first_name}
    ${actual_first_name}=    Get Value    ${FIRST_NAME_INPUT}
    Should Be Equal    ${actual_first_name}    ${first_name}

Input And Verify Last Name
    [Arguments]    ${last_name}
    Input Text    ${LAST_NAME_INPUT}    ${last_name}
    ${actual_last_name}=    Get Value    ${LAST_NAME_INPUT}
    Should Be Equal    ${actual_last_name}    ${last_name}

Input And Verify Email
    [Arguments]    ${email}
    Input Text    ${EMAIL_INPUT}    ${email}
    ${actual_email}=    Get Value    ${EMAIL_INPUT}
    Should Be Equal    ${actual_email}    ${email}

Select Gender
    [Arguments]    ${gender}
    Select Radio Button    ${GENDER_GROUP}    ${gender}

Input And Verify Mobile Number
    [Arguments]    ${mobile_number}
    Input Text    ${MOBILE_NUMBER_INPUT}    ${mobile_number}
    ${actual_mobile_number}=    Get Value    ${MOBILE_NUMBER_INPUT}
    Should Be Equal    ${actual_mobile_number}    ${mobile_number}

Select Birth Date
    [Arguments]    ${year}    ${month}    ${day}
    Click Element    ${BIRTH_DATE_INPUT}
    Wait Until Element Is Visible    ${DATEPICKER_CONTAINER}
    Select From List By Value    ${YEAR_SELECT}    ${year}
    Select From List By Label    ${MONTH_SELECT}    ${month}
    Click Element    xpath=//div[contains(@aria-label,"${month} ${day}") and contains(@aria-label,"${year}")]

Add Subject
    [Arguments]    ${subject}
    Click Element    ${SUBJECT_INPUT}
    Input Text       ${SUBJECT_INPUT}    ${subject}
    Press Keys       ${SUBJECT_INPUT}    ENTER

Select And Verify Hobby
    [Arguments]    ${locator}
    Select Checkbox    ${locator}
    Checkbox Should Be Selected    ${locator}

Upload Picture
    [Arguments]    ${file_path}
    Choose File    ${PICTURE_INPUT}    ${file_path}

Input And Verify Current Address
    [Arguments]    ${current_address}
    Input Text    ${CURRENT_ADDRESS_INPUT}    ${current_address}
    ${actual_current_address}=    Get Value    ${CURRENT_ADDRESS_INPUT}
    Should Be Equal    ${actual_current_address}    ${current_address}

Select State
    [Arguments]    ${state}
    Scroll To Element Center         ${STATE_INPUT}
    Input Text                       ${STATE_INPUT}    ${state}
    Press Keys                       NONE              ENTER

Select City
    [Arguments]    ${city}
    Scroll To Element Center         ${CITY_INPUT}
    Input Text                       ${CITY_INPUT}    ${city}
    Press Keys                       NONE             ENTER

Click Submit Button
    Scroll To Element Center         ${SUBMIT_BUTTON}
    Click Element                    ${SUBMIT_BUTTON}

Verify Submission Modal Message
    Wait Until Element Is Visible    ${SUCCESS_MODAL}
    Element Text Should Be           ${SUCCESS_MODAL}    ${SUBMISSION_SUCCESS_MESSAGE}

Verify Modal Field
    [Arguments]    ${label}    ${expected}
    Element Text Should Be
    ...    xpath=//td[text()='${label}']/following-sibling::td
    ...    ${expected}

Verify City Options
    [Arguments]    @{expected_cities}
    Scroll To Element Center         ${CITY_INPUT}
    Click Element                    ${CITY_INPUT}
    FOR    ${city}    IN    @{expected_cities}
        Element Should Be Visible
        ...    xpath=//div[@role='option' and normalize-space()='${city}']
    END
    Press Keys    NONE    ESCAPE

Fill Registration Form With Required Fields
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Select Gender                       ${GENDER_MALE}
    Input And Verify Mobile Number      ${VALID_MOBILE_NUMBER}

Remove Subject
    [Arguments]    ${subject}
    Click Element    xpath=//div[@aria-label='Remove ${subject}']
