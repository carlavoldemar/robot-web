** Settings **
Library  SeleniumLibrary

** Variables **
${SITE_URL}  https://automationpratice.com.br/ 
${USUARIO_EMAIL}  qazando@teste.com
${USUARIO_SENHA}  123456
${LOGIN_REALIZADO}  Login realizado

** Keywords **
Esperar Implicitamente
    [Arguments]  ${tempo}
    Set Selenium Implicit Wait  ${tempo}s

Acessar Site da Qazando
    Open Browser  ${SITE_URL}  chrome
    Esperar Elemento  5

Aguardar Site Carregar
    Sleep  5s

Abrir esse site
    [Arguments]  ${url}
    Open Browser  ${url}  chrome

Clicar no link do Login
    Click Element  xpath://a[@href='/login']

Preencher Campo de Email
    Input Text  id:user  ${USUARIO_EMAIL}

Preencher Campo de Senha
    Input Text  id:password  ${USUARIO_SENHA}

Clicar no botão de Login
    Click Element  id:btnLogin

Verificar texto login realizado
    ${texto_atual}  Get Text  id:swal2-title
    Should Be Equal As Strings  ${texto_atual}  ${LOGIN_REALIZADO}

Esperar Elemento
    [Arguments]  ${tempo}
    Set Selenium Implicit Wait  ${tempo}s


** Test Cases **
Cenário 1: Efetuar Login Válido
    [Tags]  Teste4
    Acessar Site da Qazando
    Clicar no link do Login
    Preencher Campo de Email
    Preencher Campo de Senha
    Clicar no botão de Login
    Verificar texto login realizado
