*** Settings ***
Library     Browser
Resource     ../../resources/keywords/BrowserSetup.robot
Resource     ../../resources/pages/LoginPage.robot
Resource     ../../resources/pages/MessagesPage.robot


*** Keywords ***
que estou na página de login
    Abrir Navegador
    Acessar Página de Login


informo o email "${email}" e a senha "${senha}"
    Informar Credenciais     ${email}    ${senha}


clico no botão de login
    Clicar no Botão Login
    
deve exibir mensagem de erro
    Mensagem De Erro Deve Estar Visivel     
    Mensagem De Erro Deve Conter    Email e/ou senha inválidos
    Fechar Navegador