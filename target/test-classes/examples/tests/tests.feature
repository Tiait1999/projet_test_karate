Feature:description test rest api

Background:
    * url "https://api.restful-api.dev"
@getallobject
Scenario:get all objets
    Given path "objects"
    When method get
    Then status 200
@getobject
Scenario:get objet by id 1
  
    Given path "objects/1"
    When method get 
    Then status 200
@createobjet
Scenario:
    Given  path "objects"
    * def request_body =
    """
    {
        "id": "7",
        "name": "Apple MacBook Pro 16",
        "data": {
            "year": 2019,
            "price": 1849.99,
            "CPU model": "Intel Core i9",
            "Hard disk size": "1 TB"
        }
    }
    """
    And request request_body
    And method post
    Then status 200
    * def id_resp = response.id
    #get object by id
    Given path "objects" , id_resp
    When method get
    Then status 200
    Then match response.name == request_body.name
    # update year and price
    Given  path "objects" , id_resp
    * def request_body_1 =
        """
    {
        "name": "Apple MacBook Pro 16",
        "data": {
            "year": 2015,
            "price": 3000,
            "CPU model": "Intel Core i9",
            "Hard disk size": "1 TB",
            "color": "silver"
        }
    }
    """
    And request request_body_1
    And method put
    Then status 200
    Then match response.data.year == request_body_1.data.year
    Then match response.data.price == request_body_1.data.price







