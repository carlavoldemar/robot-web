** Settings **
Library  SeleniumLibrary

** Variables **
${SITE_URL}  https://automationpratice.com.br/ 
${USUARIO_EMAIL}  qazando@teste.com
${USUARIO_SENHA}  123456
${LOGIN_REALIZADO}  Login realizado

** Keywords **
Acessar Site da Qazando
    Open Browser  ${SITE_URL}  chrome

Aguardar Site Carregar
    Sleep  5s

Abrir esse site
    [Arguments]  ${url}
    Open Browser  ${url}  chrome

Clicar no link do Login
    Click Element  xpath://a[@href='/login']

Preencher Campo de Email
    Input Text  id:user  ${USUARIO_EMAIL}

Tirar Print
    Capture Page Screenshot

Preencher Campo de Senha
    Input Text  id:password  ${USUARIO_SENHA}

Clicar no botão de Login
    Click Element  id:btnLogin

Verificar texto login realizado
    ${texto_atual}  Get Text  id:swal2-title

    Should Be Equal As Strings  ${texto_atual}  ${LOGIN_REALIZADO}

** Test Cases **
Cenário 1: Acessando o site da Qazando
    [Tags]  Teste1
    Acessar Site da Qazando
    Aguardar Site Carregar

Cenário 2: Efetuar Login Válido
    [Tags]  Teste2
    Acessar Site da Qazando
    Aguardar Site Carregar
    Clicar no link do Login
    Aguardar Site Carregar
    Preencher Campo de Email
    Tirar Print
    Preencher Campo de Senha
    Aguardar Site Carregar
    Clicar no botão de Login
    Tirar Print
    Aguardar Site Carregar
    Verificar texto login realizado
    Tirar Print

Cenário 3: Testando valor passado por argumento
    [Tags]  Teste3
    Abrir esse site  https://automationpratice.com.br/
