*** Settings ***
Documentation       Locators centralizados para reduzir duplicacao e facilitar manutencao.


*** Variables ***
${BTN_CONSENT}                      css=.fc-cta-consent
${LINK_SIGNUP_LOGIN}                xpath=//a[contains(., 'Signup / Login')]
${LINK_PRODUCTS}                    xpath=//a[contains(., 'Products')]
${LINK_CART}                        xpath=//a[contains(., 'Cart')]
${LINK_LOGOUT}                      xpath=//a[contains(., 'Logout')]
${LINK_DELETE_ACCOUNT}              xpath=//a[contains(., 'Delete Account')]

${INPUT_LOGIN_EMAIL}                css=input[data-qa="login-email"]
${INPUT_LOGIN_PASSWORD}             css=input[data-qa="login-password"]
${BTN_LOGIN}                        css=button[data-qa="login-button"]
${MSG_LOGIN_ERROR}                  xpath=//*[contains(text(), 'Your email or password is incorrect!')]
${MSG_LOGGED_AS}                    xpath=//a[contains(., 'Logged in as')]

${INPUT_SIGNUP_NAME}                css=input[data-qa="signup-name"]
${INPUT_SIGNUP_EMAIL}               css=input[data-qa="signup-email"]
${BTN_SIGNUP}                       css=button[data-qa="signup-button"]
${TITLE_ENTER_ACCOUNT_INFO}         xpath=//*[contains(text(), 'Enter Account Information')]
${RADIO_TITLE_MR}                   id=id_gender1
${INPUT_PASSWORD}                   id=password
${SELECT_DAY}                       id=days
${SELECT_MONTH}                     id=months
${SELECT_YEAR}                      id=years
${CHECK_NEWSLETTER}                 id=newsletter
${CHECK_OFFERS}                     id=optin
${INPUT_FIRST_NAME}                 id=first_name
${INPUT_LAST_NAME}                  id=last_name
${INPUT_COMPANY}                    id=company
${INPUT_ADDRESS}                    id=address1
${SELECT_COUNTRY}                   id=country
${INPUT_STATE}                      id=state
${INPUT_CITY}                       id=city
${INPUT_ZIPCODE}                    id=zipcode
${INPUT_MOBILE}                     id=mobile_number
${BTN_CREATE_ACCOUNT}               css=button[data-qa="create-account"]
${MSG_ACCOUNT_CREATED}              xpath=//*[contains(text(), 'Account Created!')]
${MSG_ACCOUNT_DELETED}              xpath=//*[contains(text(), 'Account Deleted!')]
${BTN_CONTINUE}                     css=a[data-qa="continue-button"]

${FIRST_PRODUCT_ADD_TO_CART}        xpath=(//a[contains(@class, 'add-to-cart') and @data-product-id])[1]
${BTN_CONTINUE_SHOPPING}            xpath=//button[contains(., 'Continue Shopping')]
${BTN_VIEW_CART_MODAL}              xpath=//u[contains(., 'View Cart')]
${BTN_PROCEED_CHECKOUT}             xpath=//a[contains(., 'Proceed To Checkout')]
${TEXT_CART_PRODUCT}                css=.cart_description
${TEXT_ORDER_REVIEW}                xpath=//*[contains(text(), 'Review Your Order')]
${TEXT_COMMENT}                     css=textarea[name="message"]
${BTN_PLACE_ORDER}                  xpath=//a[contains(., 'Place Order')]
${INPUT_CARD_NAME}                  css=input[data-qa="name-on-card"]
${INPUT_CARD_NUMBER}                css=input[data-qa="card-number"]
${INPUT_CVC}                        css=input[data-qa="cvc"]
${INPUT_EXPIRATION_MONTH}           css=input[data-qa="expiry-month"]
${INPUT_EXPIRATION_YEAR}            css=input[data-qa="expiry-year"]
${BTN_PAY_CONFIRM}                  css=button[data-qa="pay-button"]
${MSG_ORDER_PLACED}                 xpath=//*[contains(text(), 'Order Placed!') or contains(text(), 'Congratulations!')]
