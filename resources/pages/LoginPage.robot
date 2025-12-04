*** Settings ***
Library     Browser

*** Variables ***
${INPUT_EMAIL}      css=input[name="email"]
${INPUT_SENHA}      css=input[name="password"]
${BTN_LOGIN}        css=button[type="submit"]
${MSG_ERRO}         css=.alert.alert-secondary.alert-dismissible


*** Keywords ***
Acessar Página de Login
    Go To     https://front.serverest.dev/login


Informar Credenciais
    [Arguments]     ${email}    ${senha}
    Fill Text       ${INPUT_EMAIL}      ${email}
    Fill Text       ${INPUT_SENHA}      ${senha}


Clicar no Botão Login
    Click     ${BTN_LOGIN}


Mensagem de Erro Deve Aparecer
    Wait For Elements State        ${MSG_ERRO}      visible     timeout=20s
    ${mensagem}=       Get Text     ${MSG_ERRO}
    Should Be Equal        ${mensagem}       Email e/ou senha inválidos