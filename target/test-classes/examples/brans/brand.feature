Feature:exercice
  Background:
    * url "https://api.practicesoftwaretesting.com"
    * def Faker = Java.type('com.github.javafaker.Faker')
    * def faker = new Faker()
    * def email = faker.internet().emailAddress()
  * def password = faker.internet().password(10, 20, true, true, true) + "@A1"
  * def password2 = faker.internet().password(10, 20, true, true, true) + "@Z3"
    


    @creebrand
  Scenario: verifier code 201
    
    Given path "brands"
    * def name = faker.name().fullName()
    * def slug = faker.name().firstName()
    * def request_body =
    """
    {
    "name": "#(name)",
    "slug": "#(slug)"
    }
    """
    And request request_body
    When method post
    Then status 201

    Then match response.name == request_body.name
    Then match response.slug == request_body.slug
    * def id_resp = response.id
    * def slug_post = response.slug
   
    # update name
    Given  path "brands" , id_resp
    * def slug_put = faker.name().firstName()
    * def request_body_1 =
    """
    {
    "name": "#(request_body.name)",
    "slug": "#(slug_put)"
    }
    """
    And request request_body_1
    And method put
    Then status 200
    Then match response.success == true
  @scenario2
  Scenario: creation de compte + login + changer le motdepasse

    #********************************************Register***************************************

    Given path "users/register"
    * def request_body =
    """
    {
    "first_name": "John",
    "last_name": "Doe",
    "address": {
        "street": "Street 1",
        "house_number": "12",
        "city": "City",
        "state": "State",
        "country": "Country",
        "postal_code": "1234AA"
    },
    "phone": "0987654321",
    "dob": "1970-01-01",
    "password": "#(password)",
    "email": "#(email)"
    }
    """
    And request request_body
    When method post
    Then status 201
    #********************************************Login***************************************
    Given path "users/login"
    
    * def request_body =
    """
    {
    "email": "#(request_body.email)",
    "password": "#(request_body.password)"
    }
    """
    And request request_body
    When method post
    Then status 200
    * def token = response.access_token
    #********************************************changepassword***************************************
    Given path "users/change-password"
    #pour authoriser le login
    And header Authorization = 'Bearer ' + token 
    * def request_body_change =
    """
    {
    "current_password": "#(request_body.password)",
    "new_password": "#(password2)",
    "new_password_confirmation": "#(password2)"
    }
    """
    And request request_body_change
    And method post
    Then status 200
    #********************************************logout***********************************************
    Given path "users/logout"
    And header Authorization = 'Bearer ' + token 
    When method get 
    Then status 200
    Then match response.message == "Successfully logged out"

    #********************************************loginwithnewpassword***********************************************
    Given path "users/login"
    * def request_body_3 =
    """
    {
    "email": "#(email)",
    "password": "#(password2)"
    }
    """
    And request request_body_3
    When method post
    Then status 200
    * def token2 = response.access_token
    #********************************************me*****************************************************************
    Given path "users/me"
    And header Authorization = 'Bearer ' + token2
    When method get 
    Then status 200
    Then match request_body.email == response.email

    











    
   
   
   
    


    







