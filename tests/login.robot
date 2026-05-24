*** Settings ***
Documentation       Validacoes de autenticacao para portfolio QA bancario/financeiro.
Resource            ../resources/keywords.robot
Test Setup          Open Banking Web Application
Test Teardown       Cleanup Test Session
Test Tags           web    authentication    banking


*** Test Cases ***
Valid Login Should Authenticate Existing Customer
    [Documentation]    Cria uma conta temporaria e valida autenticacao com credenciais validas.
    [Tags]    smoke    positive
    ${customer}=    Load Test User    new_customer
    ${email}=    Build Unique Email    ${customer}[email_prefix]
    Create Customer Account    ${customer}    ${email}
    Logout Customer
    Login With Credentials And Validate    ${email}    ${customer}[password]

Invalid Login Should Show Business Error
    [Documentation]    Garante mensagem controlada para credenciais invalidas.
    [Tags]    negative
    Login With User From Test Data    invalid_user
    Validate Invalid Login Message
