@Test
Feature: Création  plusieurs utilisateurs

  Background:
    * url baseUrl

  Scenario Outline: Créer plusieurs utilisateurs
    Given path 'users'
    And request
      """
      {
      "name": "<name>",
      "username": "<username>",
      "email": "<email>"
      }
      """
    When method POST
    Then status 201

    And match response.name ==  "<name>"

    Examples:
      | name | username | email |
      | Noor | noor_bellali | noor@gmail.com |
      | Ameni | ameni_bellali | ameni@gmail.com |


