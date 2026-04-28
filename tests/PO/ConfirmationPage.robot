*** Settings ***
Library          SeleniumLibrary

*** Keywords ***
Enter the country and select the terms
    [Arguments]    ${country_Name}
    # TODO: Pega aquí tus acciones de Selenium para introducir el país y marcar la casilla
    Log    Introduciendo el país: ${country_Name}

Purchase the product and Confirm the Purchase
    # TODO: Pega aquí el clic final y la validación del mensaje de éxito
    Log    Confirmando compra