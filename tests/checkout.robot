*** Settings ***
Documentation       Fluxo de compra simulando transacao financeira fim a fim.
Resource            ../resources/keywords.robot
Test Setup          Open Banking Web Application
Test Teardown       Cleanup Test Session
Test Tags           web    checkout    transaction    banking


*** Test Cases ***
Registered Customer Should Complete Simulated Card Transaction
    [Documentation]    Cobre jornada critica: cadastro, carrinho, checkout e confirmacao de pagamento simulado.
    [Tags]    e2e    critical-path
    Register New Customer From Test Data
    Complete Simulated Transaction
