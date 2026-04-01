@Test
Feature: Test API GET - Récupération utilisateur

  Background:
    * url baseUrl

  Scenario Outline: Vérifier la récupération d'un utilisateur avec différents IDs
    Given path 'users', <userId>
    When method GET
    Then status <statusCode>

    And match response.id == <userId>
    And match response.name == <name>

    Examples:
      | userId | statusCode | name |
      | 1 | 200 | "Leanne Graham" |
      | 2 | 200 | "Ervin Howell" |