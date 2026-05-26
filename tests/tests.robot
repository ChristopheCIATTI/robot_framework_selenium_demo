*** Settings ***
Resource    ../resources/setup.resource
# Specifique Test
Resource    ../resources/resources.resource
Resource    ../resources/steps.resource
#Resource    ../resources/

Library    SeleniumLibrary
Library    String
Library    Collections

*** Variables ***
${URL}     https://www.saucedemo.com
${BROWSER}  Firefox

# login
${auth_user}    standard_user
${auth_password}    secret_sauce

# xpath
${auth_user_xpath}  //*[@id="user-name"]
${auth_password_xpath}      //*[@id="password"]
${login_button}     //*[@id="login-button"]


# Add to cart
# variable of xpath
${item_name_1}    sauce-labs-backpack
${item_name_2}    sauce-labs-bike-light

#Customer
${customer_name}    Jean
${customer_last_name}   MARTIN
${customer_zip_code}    75001

*** Keywords ***
#Delai demarrage
#    Sleep    300


*** Test Cases ***

# Note :
# Pour rester dans un temps assez contenue, certains xpath on une qualité faible..
# Et tout est decrit dans un fichier comme presenter, en regle general, le fichier .robot et que un fichier d'appel
# Les steps de test sont dans un fichier strep.resources
# et les valeur dans une fichier variable.resource
# ainsi que les fonctions utiliser par les step de tests avec un fihcier keywords.resources
# de plus usuellement les fonction comme click element sont utilise a traver un bridge pour les joindres avec "Element Should Be Visible"
# sans surhcarger les test



TC01

    # Step 00 : Fonctions de test setups
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    #=====================================#
    # Step 01 : login et authentification
    #=====================================#

    Element Should Be Visible   //*[@id="user-name"]
    Element Should Be Visible   //*[@id="password"]
    Element Should Be Visible   //*[@id="login-button"]

    Click Element    //*[@id="user-name"]
    Input Text     //*[@id="user-name"]    ${auth_user}

    Click Element    //*[@id="password"]
    Input Password     //*[@id="password"]    ${auth_password}

    Click Element    //*[@id="login-button"]

    #==========================================#
    # Step 02 : Ajouter des produits au panier
    #==========================================#

    Element Should Be Visible   xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[2]/div[2]/div
    Element Should Be Visible   xpath=/html/body/div/div/div/div[2]/div/div/div/div[2]/div[2]/div[2]/div

    Element Should Be Visible   xpath=//*[@id="add-to-cart-sauce-labs-backpack"]
    Element Should Be Visible   xpath=//*[@id="add-to-cart-sauce-labs-bike-light"]


    ${get_price_sauce-labs-backpack}=    Get Text    xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[2]/div[2]/div
    @{parts}=    Split String    ${get_price_sauce-labs-backpack}    $
    ${get_price_sauce-labs-backpack}=    Set Variable    ${parts}[1]
    log     ${get_price_sauce-labs-backpack}

    ${get_price_sauce-labs-bike-light}=    Get Text    xpath=/html/body/div/div/div/div[2]/div/div/div/div[2]/div[2]/div[2]/div
    @{parts}=    Split String    ${get_price_sauce-labs-bike-light}    $
    ${get_price_sauce-labs-bike-light}=    Set Variable    ${parts}[1]
    log     ${get_price_sauce-labs-bike-light}

    #Ajout au panier les items

   Click Element    //*[@id="add-to-cart-sauce-labs-backpack"]
   Click Element    //*[@id="add-to-cart-sauce-labs-bike-light"]

    #===============================================================#
    # Setp 03 : Verfier le prix des items dans le panier et valider
    #===============================================================#

    Element Should Be Visible   //*[@id="shopping_cart_container"]

    # Go to cart
    Click Element    //*[@id="shopping_cart_container"]


    #Verifier la presence des deux producs et du prix

    # item 1
    Element Should Be Visible    xpath=/html/body/div/div/div/div[2]/div/div[1]/div[3]/div[2]
    # item 2
    Element Should Be Visible    xpath=//*[@id="item_0_title_link"]/div

    # item 1 quantity
    ${item_1_quantity}  Get Text    //*[@id="cart_contents_container"]/div/div[1]/div[3]/div[1]
    Should Be Equal    ${item_1_quantity}    1
    # item 2 quantity
    ${item_2_quantity}  Get Text    //*[@id="cart_contents_container"]/div/div[1]/div[4]/div[1]
    Should Be Equal    ${item_2_quantity}    1

    # Check le prix :
    ${item_1_price}  Get Text    //*[@id="cart_contents_container"]/div/div[1]/div[3]/div[2]/div[2]/div
    @{parts}=    Split String    ${item_1_price}    $
    ${item_1_price}=    Set Variable    ${parts}[1]
    Should Be Equal    ${item_1_price}    ${get_price_sauce-labs-backpack}


    ${item_2_price}  Get Text    //*[@id="cart_contents_container"]/div/div[1]/div[4]/div[2]/div[2]/div
    @{parts}=    Split String    ${item_2_price}    $
    ${item_2_price}=    Set Variable    ${parts}[1]
    Should Be Equal    ${item_2_price}    ${get_price_sauce-labs-bike-light}

    #================================#
    # Step 04 : Traiter le checkout
    #================================#

    Element Should Be Visible   xpath=//*[@id="checkout"]
    Click Element   xpath=//*[@id="checkout"]

    # Checkout
    Element Should Be Visible   xpath=//*[@id="first-name"]
    Element Should Be Visible   xpath=//*[@id="last-name"]
    Element Should Be Visible   xpath=//*[@id="postal-code"]

    Input Text      xpath=//*[@id="first-name"]     ${customer_name}
    Input Text      xpath=//*[@id="last-name"]      ${customer_last_name}
    Input Text      xpath=//*[@id="postal-code"]    ${customer_zip_code}

    Element Should Be Visible   //*[@id="continue"]
    Click Element   //*[@id="continue"]


    # sous total des articles
    ${sub_total}=   Evaluate    ${item_1_price} + ${item_2_price}

    Element Should Be Visible   //*[@class="summary_subtotal_label"]
    ${cart_total}  Get Text    //*[@class="summary_subtotal_label"]
    @{parts}=    Split String    ${cart_total}    $
    ${cart_total}=    Set Variable    ${parts}[1]

    # verfications du sous total des articles entre leur prix afficher et facture
    Should Be Equal As Numbers  ${cart_total}    ${sub_total}


    # Step 99 : Test Turndown
    Close Browser


