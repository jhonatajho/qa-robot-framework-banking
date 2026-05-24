*** Settings ***
Documentation       Keywords reutilizaveis para fluxos web com foco em clareza e manutencao.
Resource            variables.robot
Resource            locators.robot
Library             SeleniumLibrary    timeout=${TIMEOUT}
Library             JSONLibrary
Library             String


*** Keywords ***
Open Banking Web Application
    [Documentation]    Abre a aplicacao alvo com configuracao compativel com execucao local e CI.
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    ${headless_enabled}=    Convert To Boolean    ${HEADLESS}
    Run Keyword If    ${headless_enabled}    Call Method    ${options}    add_argument    --headless
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    Open Browser    ${BASE_URL}    ${BROWSER}    options=${options}
    Set Selenium Timeout    ${TIMEOUT}
    Set Window Size    1440    1000
    Accept Consent If Visible
    Remove Advertising Overlays
    Title Should Be    Automation Exercise

Wait And Click
    [Arguments]    ${locator}
    [Documentation]    Aguarda o elemento estar visivel, remove overlays e executa o clique.
    Wait Until Element Is Visible    ${locator}
    Remove Advertising Overlays
    Click Element    ${locator}

Wait And Input Text
    [Arguments]    ${locator}    ${text}
    [Documentation]    Aguarda o campo estar visivel, limpa o conteudo e preenche o valor informado.
    Wait Until Element Is Visible    ${locator}
    Clear Element Text    ${locator}
    Input Text    ${locator}    ${text}

Wait And Input Password
    [Arguments]    ${locator}    ${password}
    [Documentation]    Aguarda o campo estar visivel, limpa o conteudo e preenche valor protegido.
    Wait Until Element Is Visible    ${locator}
    Clear Element Text    ${locator}
    Input Password    ${locator}    ${password}

Close Banking Web Application
    [Documentation]    Fecha o navegador garantindo limpeza entre cenarios.
    Close All Browsers

Cleanup Test Session
    [Documentation]    Executa limpeza funcional quando possivel e encerra o navegador.
    Run Keyword And Ignore Error    Delete Account If Logged In
    Close Banking Web Application

Accept Consent If Visible
    [Documentation]    Trata banner de consentimento quando exibido.
    ${visible}=    Run Keyword And Return Status    Page Should Contain Element    ${BTN_CONSENT}
    Run Keyword If    ${visible}    Wait And Click    ${BTN_CONSENT}

Remove Advertising Overlays
    [Documentation]    Remove iframes de anuncios que podem interceptar cliques na aplicacao publica.
    Execute Javascript
    ...    document.querySelectorAll('iframe, ins.adsbygoogle, div[id^="google_ads"], div[id^="ad_position"]').forEach(element => element.remove());

Load Test User
    [Arguments]    ${user_key}
    [Documentation]    Carrega um usuario do arquivo JSON centralizado.
    ${json}=    Load JSON From File    ${TEST_DATA_FILE}
    ${user}=    Get Value From Json    ${json}    $.${user_key}
    RETURN    ${user}[0]

Build Unique Email
    [Arguments]    ${prefix}
    [Documentation]    Gera e-mail unico para reduzir colisao de massa em execucoes repetidas.
    ${random}=    Generate Random String    8    [LOWER][NUMBERS]
    ${email}=    Set Variable    ${prefix}.${random}@example.com
    RETURN    ${email}

Go To Signup Login Page
    Go To    ${BASE_URL}
    Accept Consent If Visible
    Remove Advertising Overlays
    Wait And Click    ${LINK_SIGNUP_LOGIN}
    Wait Until Element Is Visible    ${INPUT_LOGIN_EMAIL}

Submit Login
    [Arguments]    ${email}    ${password}
    Remove Advertising Overlays
    Wait And Input Text    ${INPUT_LOGIN_EMAIL}    ${email}
    Wait And Input Password    ${INPUT_LOGIN_PASSWORD}    ${password}
    Click Button    ${BTN_LOGIN}

Login With Credentials And Validate
    [Arguments]    ${email}    ${password}
    FOR    ${attempt}    IN RANGE    2
        Submit Login    ${email}    ${password}
        ${logged}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${MSG_LOGGED_AS}    10s
        Exit For Loop If    ${logged}
        Go To Signup Login Page
    END
    Validate Logged User

Login With User From Test Data
    [Arguments]    ${user_key}
    ${user}=    Load Test User    ${user_key}
    Go To Signup Login Page
    Submit Login    ${user}[email]    ${user}[password]

Validate Logged User
    Wait Until Element Is Visible    ${MSG_LOGGED_AS}
    Page Should Contain Element    ${LINK_LOGOUT}

Logout Customer
    Wait Until Element Is Visible    ${LINK_LOGOUT}
    Click Element    ${LINK_LOGOUT}
    Wait Until Element Is Visible    ${INPUT_LOGIN_EMAIL}

Validate Invalid Login Message
    Wait Until Element Is Visible    ${MSG_LOGIN_ERROR}
    Element Text Should Be    ${MSG_LOGIN_ERROR}    Your email or password is incorrect!

Start Customer Registration
    [Arguments]    ${name}    ${email}
    Go To Signup Login Page
    Wait And Input Text    ${INPUT_SIGNUP_NAME}    ${name}
    Wait And Input Text    ${INPUT_SIGNUP_EMAIL}    ${email}
    Click Button    ${BTN_SIGNUP}

Validate Required Fields On Account Form
    [Documentation]    Verifica validacao HTML5 dos campos obrigatorios no cadastro.
    Wait Until Element Is Visible    ${BTN_CREATE_ACCOUNT}
    Click Button    ${BTN_CREATE_ACCOUNT}
    Element Attribute Value Should Be    ${INPUT_PASSWORD}    required    true
    Element Attribute Value Should Be    ${INPUT_FIRST_NAME}    required    true
    Element Attribute Value Should Be    ${INPUT_LAST_NAME}    required    true
    Element Attribute Value Should Be    ${INPUT_ADDRESS}    required    true

Fill Account Information
    [Arguments]    ${customer}
    Wait Until Element Is Visible    ${TITLE_ENTER_ACCOUNT_INFO}
    Remove Advertising Overlays
    Click Element    ${RADIO_TITLE_MR}
    Input Password    ${INPUT_PASSWORD}    ${customer}[password]
    Select From List By Value    ${SELECT_DAY}    10
    Select From List By Value    ${SELECT_MONTH}    5
    Select From List By Value    ${SELECT_YEAR}    1990
    Remove Advertising Overlays
    Select Checkbox    ${CHECK_NEWSLETTER}
    Remove Advertising Overlays
    Select Checkbox    ${CHECK_OFFERS}
    Input Text    ${INPUT_FIRST_NAME}    ${customer}[first_name]
    Input Text    ${INPUT_LAST_NAME}    ${customer}[last_name]
    Input Text    ${INPUT_COMPANY}    ${customer}[company]
    Input Text    ${INPUT_ADDRESS}    ${customer}[address]
    Select From List By Label    ${SELECT_COUNTRY}    ${customer}[country]
    Input Text    ${INPUT_STATE}    ${customer}[state]
    Input Text    ${INPUT_CITY}    ${customer}[city]
    Input Text    ${INPUT_ZIPCODE}    ${customer}[zipcode]
    Input Text    ${INPUT_MOBILE}    ${customer}[mobile]

Create Customer Account
    [Arguments]    ${customer}    ${email}
    Start Customer Registration    ${customer}[name]    ${email}
    Fill Account Information    ${customer}
    Remove Advertising Overlays
    Click Button    ${BTN_CREATE_ACCOUNT}
    Wait Until Element Is Visible    ${MSG_ACCOUNT_CREATED}
    Remove Advertising Overlays
    Click Element    ${BTN_CONTINUE}
    Go To    ${BASE_URL}
    Remove Advertising Overlays
    Validate Logged User

Register New Customer From Test Data
    ${customer}=    Load Test User    new_customer
    ${email}=    Build Unique Email    ${customer}[email_prefix]
    Create Customer Account    ${customer}    ${email}
    RETURN    ${email}

Delete Account If Logged In
    [Documentation]    Remove conta criada durante o teste quando a opcao estiver disponivel.
    Remove Advertising Overlays
    ${available}=    Run Keyword And Return Status    Page Should Contain Element    ${LINK_DELETE_ACCOUNT}
    IF    ${available}
        Wait And Click    ${LINK_DELETE_ACCOUNT}
        Wait Until Element Is Visible    ${MSG_ACCOUNT_DELETED}
        Wait And Click    ${BTN_CONTINUE}
    END

Add First Product To Cart
    Remove Advertising Overlays
    Wait And Click    ${LINK_PRODUCTS}
    Remove Advertising Overlays
    Wait Until Element Is Visible    ${FIRST_PRODUCT_ADD_TO_CART}
    Scroll Element Into View    ${FIRST_PRODUCT_ADD_TO_CART}
    Wait And Click    ${FIRST_PRODUCT_ADD_TO_CART}
    Wait Until Element Is Visible    ${BTN_VIEW_CART_MODAL}
    Wait And Click    ${BTN_VIEW_CART_MODAL}
    Wait Until Element Is Visible    ${TEXT_CART_PRODUCT}

Proceed To Checkout
    Wait And Click    ${BTN_PROCEED_CHECKOUT}
    Wait Until Element Is Visible    ${TEXT_ORDER_REVIEW}

Fill Payment Information
    ${payment}=    Load Test User    payment
    Wait And Input Text    ${TEXT_COMMENT}    Portfolio QA: simulated card transaction for banking risk coverage.
    Wait And Click    ${BTN_PLACE_ORDER}
    Wait Until Element Is Visible    ${INPUT_CARD_NAME}
    Wait And Input Text    ${INPUT_CARD_NAME}    ${payment}[card_name]
    Wait And Input Text    ${INPUT_CARD_NUMBER}    ${payment}[card_number]
    Wait And Input Text    ${INPUT_CVC}    ${payment}[cvc]
    Wait And Input Text    ${INPUT_EXPIRATION_MONTH}    ${payment}[expiration_month]
    Wait And Input Text    ${INPUT_EXPIRATION_YEAR}    ${payment}[expiration_year]

Confirm Payment
    Click Button    ${BTN_PAY_CONFIRM}
    Wait Until Element Is Visible    ${MSG_ORDER_PLACED}

Complete Simulated Transaction
    Add First Product To Cart
    Proceed To Checkout
    Fill Payment Information
    Confirm Payment
