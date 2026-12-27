*** Settings ***
Library    RequestsLibrary
Library    Collections


*** Variables ***
${Base_URL}    https://mock-api-h0g7.onrender.com/
${API_KEY}     Cle-API-ReqRes-test-academy


*** Test Cases ***
Test Requete Sans Authentification
    ${Reponse}=    GET    ${Base_URL}api/users/1
    ...    expected_status=any
    Should Be True    ${Reponse.status_code} in [401, 403]

Test Requete Avec Cle API Invalide
    &{headers}=    Create Dictionary    Authorization=Bearer cle-invalide

    ${Reponse}=    GET    ${Base_URL}api/users/1
    ...    headers=${headers}
    ...    expected_status=any
    Should Be True    ${Reponse.status_code} in [401, 403]

Test Requete POST Corps Invalide
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}
    &{Corps_Invalide}=    Create Dictionary    first_name=SeulementPrenom

    ${Reponse}=    POST    ${Base_URL}api/users
    ...    json=${Corps_Invalide}
    ...    headers=${headers}
    ...    expected_status=422
    Dictionary Should Contain Key    ${Reponse.json()}    detail
