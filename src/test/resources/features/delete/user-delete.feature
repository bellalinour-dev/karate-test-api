@Test
Feature: Suppression utilisateur

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * configure timeouts = 5000
    * configure retry = {count: 3, interval : 2000}

  Scenario: Supprimer  un utilisateur et vérifier réponse vide
    Given path 'users', 1
    When method Delete
    Then status 200

    And match response == {}

