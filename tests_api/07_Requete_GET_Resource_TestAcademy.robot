*** Settings ***
Library    RequestsLibrary
Library    Collections


*** Variables ***
${Base_URL}        https://mock-api-h0g7.onrender.com/
${API_KEY}         Cle-API-ReqRes-test-academy
${Id_Ressource}    1


*** Test Cases ***
Test Requete GET Ressource Par ID
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/unknown/${Id_Ressource}
    ...    headers=${headers}
    ...    expected_status=200

    ${Corps}=    Set Variable    ${Reponse.json()}
    Dictionary Should Contain Key    ${Corps}    data
    Dictionary Should Contain Key    ${Corps}    support

    ${Ressource}=    Get From Dictionary    ${Corps}    data
    Should Be Equal As Integers    ${Ressource['id']}    ${Id_Ressource}
    Should Be Equal As Strings     ${Ressource['name']}    cerulean
    Should Be Equal As Integers    ${Ressource['year']}    2000
    Should Be Equal As Strings     ${Ressource['color']}    \#98B2D1
    Should Be Equal As Strings     ${Ressource['pantone_value']}    15-4020

Test Requete GET Ressource Inexistante
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/unknown/9999
    ...    headers=${headers}
    ...    expected_status=404

Test Requete GET Ressource ID Invalide
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/unknown/abc
    ...    headers=${headers}
    ...    expected_status=422
    Dictionary Should Contain Key    ${Reponse.json()}    detail
