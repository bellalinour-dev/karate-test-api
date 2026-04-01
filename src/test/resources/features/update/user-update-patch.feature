@Test
Feature: Mise à jour partielle utilisateur

  Background:
    * url baseUrl

  Scenario: Mettre à jour uniquement le nom
    Given path 'users', 1
    And request
     """
      {
      "name": "Rahma",
      }
      """
    When method PUT
    Then status 200
    And match response.name == "Rahma"