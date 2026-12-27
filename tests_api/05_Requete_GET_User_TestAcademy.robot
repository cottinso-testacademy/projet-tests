*** Settings ***
Library    RequestsLibrary
Library    Collections


*** Variables ***
${Base_URL}          https://mock-api-h0g7.onrender.com/
${API_KEY}           Cle-API-ReqRes-test-academy
${Id_Utilisateur}    1


*** Test Cases ***
Test Requete GET Utilisateur Par ID
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/users/${Id_Utilisateur}
    ...    headers=${headers}
    ...    expected_status=200

    ${Corps}=    Set Variable    ${Reponse.json()}
    Dictionary Should Contain Key    ${Corps}    data
    Dictionary Should Contain Key    ${Corps}    support

    ${Utilisateur}=    Get From Dictionary    ${Corps}    data
    Should Be Equal As Integers    ${Utilisateur['id']}    ${Id_Utilisateur}
    Should Be Equal As Strings     ${Utilisateur['first_name']}    George
    Should Be Equal As Strings     ${Utilisateur['last_name']}    Bluth
    Should Be Equal As Strings     ${Utilisateur['email']}    george.bluth@api.testacademy.fr
    Should Not Be Empty            ${Utilisateur['avatar']}

Test Requete GET Utilisateur Inexistant
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/users/9999
    ...    headers=${headers}
    ...    expected_status=404

Test Requete GET Utilisateur ID Invalide
    &{headers}=    Create Dictionary    Authorization=Bearer ${API_KEY}

    ${Reponse}=    GET    ${Base_URL}api/users/abc
    ...    headers=${headers}
    ...    expected_status=422
    Dictionary Should Contain Key    ${Reponse.json()}    detail
