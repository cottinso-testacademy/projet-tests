*** Settings ***
Library    RequestsLibrary
Library    Collections


*** Variables ***
${Base_URL}    https://mock-api-h0g7.onrender.com/
${API_KEY}     Cle-API-ReqRes-test-academy


*** Test Cases ***
Test Requete DELETE
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}
    &{Corps_Requete}=    Create Dictionary
    ...    first_name=Test
    ...    last_name=Delete
    ...    email=test.delete@chollet.com

    ${Reponse_POST}=    POST    ${Base_URL}api/users
    ...    json=${Corps_Requete}
    ...    headers=${headers}
    ...    expected_status=201

    ${Id_Utilisateur}=    Get From Dictionary    ${Reponse_POST.json()}    id

    ${Reponse_DELETE}=    DELETE    ${Base_URL}api/users/${Id_Utilisateur}
    ...    headers=${headers}
    ...    expected_status=204
