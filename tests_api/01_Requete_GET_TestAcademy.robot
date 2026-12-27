*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections


*** Variables ***
${Base_URL}    https://mock-api-h0g7.onrender.com/
${API_KEY}     Cle-API-ReqRes-test-academy


*** Test Cases ***
Test 001 Requete GET
    &{Params}=    Create Dictionary    page=1    per_page=6
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/users
    ...    params=${Params}
    ...    headers=${headers}
    ...    expected_status=200

    ${ReponseJson}=    Set Variable    ${Reponse.json()}
    ${ListeUtilisateurs}=    Get Value From Json    ${ReponseJson}    data[:]
    ${PremierUtilisateur}=    Get From List    ${ListeUtilisateurs}    0
    Should Be Equal    ${PremierUtilisateur['first_name']}    George
