#*** Variables ***  -- resource/variable.py
#*** Settings ***   -- resource/common.resource
#*** Test Cases *** -- continua no arquivo . robot
#*** Keywords ***   --  resource/common.resource


#casos de testes

*** Settings ***
Library    RequestsLibrary
Resource    ../../resources/common.resource
Variables    ../../resources/variables.py
Suite Setup    Create Token    ${url}    

*** Test Cases ***

Create Booking
    ${headers}    Create Dictionary    content-type=${content_type}
    ${body}    Evaluate    json.loads(open('./fixtures/json/booking1.json').read())

    ${response}    POST    url=${url}/booking    json=${body}    headers=${headers}


    ${response_body}    Set Variable    ${response.json()}
    Log To Console    ${response_body}

    #Status Should Be    200
    #Should Be Equal    ${response_body}[booking][firstname]    Ozzy
    #Should Be Equal    ${response_body}[booking][bookingdates][checkin]    "2025-08-21"