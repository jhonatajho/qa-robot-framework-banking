*** Settings ***
Documentation       Variaveis globais do projeto de automacao web.


*** Variables ***
${BASE_URL}                 https://automationexercise.com
${BROWSER}                  chrome
${TIMEOUT}                  15s
${HEADLESS}                 ${True}
${RESULTS_DIR}              results
${TEST_DATA_FILE}           ${CURDIR}/../test-data/users.json
${BANKING_CONTEXT}          Banking Portfolio QA
