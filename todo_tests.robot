*** Settings ***
Library           AppiumLibrary
Suite Setup       Open Application
Suite Teardown    Close Application

*** Variables ***
${REMOTE_URL}     http://localhost:4723/wd/hub
${PLATFORM_NAME}  Android
${PLATFORM_VERSION} 11
${DEVICE_NAME}    emulator-5554
${APP}            /path/to/MinimalTodo.apk

*** Test Cases ***
test_add_task_success
    [Tags]    smoke
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    platformVersion=${PLATFORM_VERSION}    deviceName=${DEVICE_NAME}    app=${APP}
    Wait Until Page Contains Element    id=addTaskButton
    Click Element    id=addTaskButton
    Input Text    id=taskEditText    Buy groceries
    Click Element    id=saveTaskButton
    Page Should Contain Text    Buy groceries

*** Keywords ***
Open Application
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    platformVersion=${PLATFORM_VERSION}    deviceName=${DEVICE_NAME}    app=${APP}