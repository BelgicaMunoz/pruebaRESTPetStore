Feature: Pruebas API PetStore

  Background:
    * url baseUrl

  @Anadir
  Scenario Outline: Validacion de API PetStore con post
    Given path 'pet'
    And header Content-Type = 'application/json'
    And request
  """
  {
    "id": <id>,
    "category": { "id": <categoryId>, "name": "<categoryName>" },
    "name": "<name>",
    "photoUrls": ["<photoUrl>"],
    "tags": [{ "id": <tagId>, "name": "<tagName>" }],
    "status": "<status>"
  }
  """
    When method post
    Then status 200

    Examples:
      | read('classpath:data/pets.csv') |


  @ConsultarPorID
  Scenario Outline: Consultar la mascota por ID
    Given path 'pet', <id>
    When method get
    Then status 200
    And match response.name == "<name>"

    Examples:
      | read('classpath:data/pets.csv') |


  @Actualizar
  Scenario Outline: Actualizar nombre y estatus a sold
    * def nuevoNombre = "<name>-vendido"

    Given path 'pet'
    And request { id: <id>, name: #(nuevoNombre), status: 'sold' }
    When method put
    Then status 200
    And match response.name == nuevoNombre
    And match response.status == 'sold'

    Examples:
      | read('classpath:data/pets.csv') |


  @ConsultarPorStatus
  Scenario: Consultar mascota por estatus sold
    Given path 'pet/findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    And match response[*].status contains 'sold'
