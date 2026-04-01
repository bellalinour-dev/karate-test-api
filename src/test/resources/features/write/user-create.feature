@Test
Feature: Création utilisateur

  Background:
    * url baseUrl

    Scenario: Créer un nouvel utilisateur
      Given path 'users'
      And request
      """
      {
      "name": "Nour",
      "username": "nour_bellali",
      "email": "nour@gmail.com"
      }
      """
      When method POST
      Then status 201

      And match response.name ==  "Nour"
      And match response.email == "nour@gmail.com"