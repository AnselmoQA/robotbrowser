*** Settings ***
Resource     steps/login_steps.robot


*** Test Cases ***
Cenário de Login Inválido
    que estou na página de login
    informo o email "testadorqa@teste.com" e a senha "Test@ndo123"
    clico no botão de login
    deve exibir mensagem de erro