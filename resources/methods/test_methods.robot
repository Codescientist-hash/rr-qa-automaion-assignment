*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Library    ../../utils/test_libraries.py

*** Variables ***


*** Keywords ***

Set Parent Directory
    ${parent_dir_path}    Get Parent Directory
    Set Suite Variable    ${parent_dir_path}

Create Web Service Session
    [Arguments]    ${session_name}    ${base_url}
    Create Session    ${session_name}    ${base_url}
    RETURN    ${session_name}

Send Get Request
    [Arguments]    ${session_name}    ${uri}    ${response_code}=200    ${authorization_key}=None    ${app_key}=None    ${app_value}=None
    ${request_headers}    Create Dictionary    Content-Type=application/json
    Run Keyword If    '${authorization_key}' != 'None'
    ...    Set To Dictionary        ${request_headers}    Authorization=${authorization_key}
    Run Keyword If    '${app_key}' != 'None'
    ...    Set To Dictionary        ${request_headers}    ${app_key}=${app_value}
    ${response}    RequestsLibrary.GET On Session    alias=${session_name }    url=${uri}    headers=${request_headers}    expected_status=${response_code}
    Log    ${response.content}
    RETURN    ${response}

Compare JSON
    [Arguments]    ${actual_json}    ${expected_json}    @{exclude_keys}
    ${actual_json}    Load Json From File    ${actual_json}
    FOR    ${key}    IN    @{exclude_keys}
        Remove From Dictionary    ${actual_json}    ${key}
        Remove From Dictionary    ${expected_json}    ${key}
    END
    Dictionaries Should Be Equal    ${actual_json}    ${expected_json}

Compare Schema
    [Arguments]    ${response_content}    ${schema_file_name}
     Run Keyword And Continue On Failure    Validate Json By Schema File    ${response_content}    ${schema_file_name}

