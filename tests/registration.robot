*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/registration_page.robot

Test Setup      Open Registration Form
Test Teardown   Close All Browsers

*** Test Cases ***
Verify Registration Form With All Input Fields
    [Tags]    valid
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Input And Verify Email              ${VALID_EMAIL}
    Select Gender                       ${GENDER_MALE}
    Input And Verify Mobile Number      ${VALID_MOBILE_NUMBER}
    Select Birth Date                   @{VALID_BIRTH_DATE_INPUT}
    Add Subject                         ${SUBJECT_MATHS}
    Select And Verify Hobby             ${HOBBY_SPORTS_CHECKBOX}
    Upload Picture                      ${PICTURE_PNG_PATH}
    Input And Verify Current Address    ${VALID_CURRENT_ADDRESS}
    Select State                        ${VALID_STATE}
    Select City                         ${VALID_CITY}
    Click Submit Button
    Verify Submission Modal Message
    Verify Modal Field                  Student Name        ${VALID_FIRST_NAME} ${VALID_LAST_NAME}
    Verify Modal Field                  Student Email       ${VALID_EMAIL}
    Verify Modal Field                  Gender              ${GENDER_MALE}
    Verify Modal Field                  Mobile              ${VALID_MOBILE_NUMBER}
    Verify Modal Field                  Date of Birth       ${VALID_BIRTH_DATE_DISPLAY}
    Verify Modal Field                  Subjects            ${SUBJECT_MATHS}      
    Verify Modal Field                  Hobbies             ${HOBBY_SPORTS_LABEL}    
    Verify Modal Field                  Picture             ${PICTURE_PNG_NAME}
    Verify Modal Field                  Address             ${VALID_CURRENT_ADDRESS}
    Verify Modal Field                  State and City      ${VALID_STATE} ${VALID_CITY}

Verify Registration Form With Required Fields Only
    [Tags]    valid
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Select Gender                       ${GENDER_FEMALE}
    Input And Verify Mobile Number      ${VALID_MOBILE_NUMBER}
    Click Submit Button
    Verify Submission Modal Message
    Verify Modal Field                  Student Name        ${VALID_FIRST_NAME} ${VALID_LAST_NAME}
    Verify Modal Field                  Gender              ${GENDER_FEMALE}
    Verify Modal Field                  Mobile              ${VALID_MOBILE_NUMBER}

Verify Registration Form With Missing First Name
    [Tags]    invalid
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Select Gender                       ${GENDER_OTHER}
    Input And Verify Mobile Number      ${VALID_MOBILE_NUMBER}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify Registration Form With Missing Last Name
    [Tags]    invalid
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Select Gender                       ${GENDER_OTHER}
    Input And Verify Mobile Number      ${VALID_MOBILE_NUMBER}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify Registration Form With Missing Gender
    [Tags]    invalid
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Input And Verify Mobile Number      ${VALID_MOBILE_NUMBER}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify Registration Form With Missing Mobile Number
    [Tags]    invalid
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Select Gender                       ${GENDER_OTHER}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify Registration Form With Mobile Number Less Than 10 Digits
    [Tags]    invalid
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Select Gender                       ${GENDER_OTHER}
    Input And Verify Mobile Number      ${INVALID_MOBILE_NUMBER_SHORT}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify Registration Form With Alphabetic Character In Mobile Number
    [Tags]    invalid
    Input And Verify First Name         ${VALID_FIRST_NAME}
    Input And Verify Last Name          ${VALID_LAST_NAME}
    Select Gender                       ${GENDER_OTHER}
    Input And Verify Mobile Number      ${INVALID_MOBILE_NUMBER_ALPHA}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify Registration Form With Email Missing @ Symbol
    [Tags]    invalid
    Fill Registration Form With Required Fields
    Input And Verify Email              ${INVALID_EMAIL_NO_AT}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify Registration Form With Invalid Email Domain Extension
    [Tags]    invalid
    Fill Registration Form With Required Fields
    Input And Verify Email              ${INVALID_EMAIL_INVALID_TLD}
    Click Submit Button
    Element Should Not Be Visible       ${SUCCESS_MODAL}

Verify City Dropdown Behavior
    [Tags]    valid
    Element Should Be Disabled          ${CITY_INPUT}
    Select State                        NCR
    Verify City Options                 Delhi     Gurgaon    Noida
    Select State                        Uttar Pradesh
    Verify City Options                 Agra      Lucknow    Merrut
    Select State                        Haryana
    Verify City Options                 Karnal    Panipat
    Select State                        Rajasthan
    Verify City Options                 Jaipur    Jaiselmer

Verify Multiple Subjects Input
    [Tags]    valid
    Fill Registration Form With Required Fields
    Add Subject                         ${SUBJECT_MATHS}
    Add Subject                         ${SUBJECT_BIOLOGY}
    Add Subject                         ${SUBJECT_CHEMISTRY}
    Add Subject                         ${SUBJECT_PHYSICS}
    Click Submit Button
    Verify Modal Field                  Subjects            ${SUBJECT_MATHS}, ${SUBJECT_BIOLOGY}, ${SUBJECT_CHEMISTRY}, ${SUBJECT_PHYSICS}

Verify Subjects Removable
    [Tags]    valid
    Fill Registration Form With Required Fields
    Add Subject                         ${SUBJECT_MATHS}
    Add Subject                         ${SUBJECT_BIOLOGY}
    Add Subject                         ${SUBJECT_CHEMISTRY}
    Add Subject                         ${SUBJECT_PHYSICS}
    Remove Subject                      ${SUBJECT_MATHS}
    Remove Subject                      ${SUBJECT_BIOLOGY}
    Remove Subject                      ${SUBJECT_CHEMISTRY}
    Remove Subject                      ${SUBJECT_PHYSICS}
    Click Submit Button
    Verify Modal Field                  Subjects            ${EMPTY}

Verify Registration Form With PNG Picture
    [Tags]    valid
    Fill Registration Form With Required Fields
    Upload Picture                      ${PICTURE_PNG_PATH}
    Click Submit Button
    Verify Submission Modal Message
    Verify Modal Field                  Picture             ${PICTURE_PNG_NAME}

Verify Registration Form With JPG Picture
    [Tags]    valid
    Fill Registration Form With Required Fields
    Upload Picture                      ${PICTURE_JPG_PATH}
    Click Submit Button
    Verify Submission Modal Message
    Verify Modal Field                  Picture             ${PICTURE_JPG_NAME}
