@Test
Feature: Mise à jour complète utilisateur

  Background:
    * url baseUrl

  Scenario: Mettre à jour un utilisateur
    Given path 'users', 1
    And request
    """
      {
      "id": 1,
      "name": "Nour",
      "username": "nour_bellali",
      "email": "nour@gmail.com"
      }
      """
    When method PUT
    Then status 200
    And match response.name == "Nour"