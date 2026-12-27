*** Settings ***
Library    RequestsLibrary
Library    Collections


*** Variables ***
${Base_URL}    https://mock-api-h0g7.onrender.com/
${API_KEY}     Cle-API-ReqRes-test-academy


*** Test Cases ***
Test Requete GET Liste Ressources
    &{Params}=    Create Dictionary    page=1    per_page=6
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/unknown
    ...    params=${Params}
    ...    headers=${headers}
    ...    expected_status=200

    ${Corps}=    Set Variable    ${Reponse.json()}
    Should Be Equal As Integers    ${Corps['page']}    1
    Should Be Equal As Integers    ${Corps['per_page']}    6
    Dictionary Should Contain Key    ${Corps}    total
    Dictionary Should Contain Key    ${Corps}    total_pages
    Dictionary Should Contain Key    ${Corps}    support

    ${Ressources}=    Get From Dictionary    ${Corps}    data
    Should Not Be Empty    ${Ressources}

    ${PremiereRessource}=    Get From List    ${Ressources}    0
    Should Be Equal As Integers    ${PremiereRessource['id']}    1
    Should Be Equal As Strings     ${PremiereRessource['name']}    cerulean
    Should Be Equal As Integers    ${PremiereRessource['year']}    2000
    Should Be Equal As Strings     ${PremiereRessource['color']}    \#98B2D1
    Should Be Equal As Strings     ${PremiereRessource['pantone_value']}    15-4020

Test Requete GET Liste Ressources Pagination Invalide
    &{Params}=    Create Dictionary    page=1    per_page=20
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/unknown
    ...    params=${Params}
    ...    headers=${headers}
    ...    expected_status=422
    Dictionary Should Contain Key    ${Reponse.json()}    detail
