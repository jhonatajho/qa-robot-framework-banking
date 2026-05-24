*** Settings ***
Documentation       Validacoes de cadastro com massa ficticia e controles de campos obrigatorios.
Resource            ../resources/keywords.robot
Test Setup          Open Banking Web Application
Test Teardown       Cleanup Test Session
Test Tags           web    registration    customer-onboarding


*** Test Cases ***
New Customer Registration Should Create Account
    [Documentation]    Simula onboarding digital de cliente com dados ficticios.
    [Tags]    smoke    positive    lgpd
    Register New Customer From Test Data
    Validate Logged User

Required Account Fields Should Be Enforced
    [Documentation]    Verifica campos minimos obrigatorios do formulario de cadastro.
    [Tags]    negative    validation
    ${customer}=    Load Test User    new_customer
    ${email}=    Build Unique Email    ${customer}[email_prefix]
    Start Customer Registration    ${customer}[name]    ${email}
    Validate Required Fields On Account Form
