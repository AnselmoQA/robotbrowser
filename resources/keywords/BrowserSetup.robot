*** Settings ***
Library     Browser

*** Keywords ***
Abrir Navegador
    New Browser     chromium     headless=False
    New Context     viewport={'width': 1280, 'height': 800}
    New Page


Fechar Navegador
    Close Browser