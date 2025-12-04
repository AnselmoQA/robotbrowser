*** Settings ***
Library     Browser


*** Variables ***
${MSG_ERRO_LOGIN}       css=.alert.alert-secondary.alert-dismissible
${MSG_SUCESSO_LOGIN}    css=.alert.alert-success
${MSG_TOAST}            css=.toast-message


*** Keywords ***
Mensagem De Erro Deve Estar Visivel
    Wait For Elements State     ${MSG_ERRO_LOGIN}   visible     timeout=5s


Mensagem De Erro Deve Conter
    [Arguments]     ${texto}
    Wait For Elements State     ${MSG_ERRO_LOGIN}   visible     timeout=5s
    ${msg}=     Get Text    ${MSG_ERRO_LOGIN}
    Should Contain      ${msg}      ${texto}
    Take Screenshot


Mensagem De Sucesso Deve Estar Visivel
    Wait For Elements State     ${MSG_SUCESSO_LOGIN}    visible


Mensagem Toast Deve Conter
    [Arguments] ${texto}
    Wait For Elements State     ${MSG_TOAST}    visible     timeout=5s
    ${msg}=     Get Text    ${MSG_TOAST}
    Should Contain      ${msg}      ${texto}    msg=Texto incorreto na mensagem
    Take Screenshot