@Test
Feature: Get All Users

  Background:
    * url baseUrl

  Scenario: Get users list
    Given path 'users'
    When method GET
    Then status 200

    And match response[1].id == 2
    And match response[1].email contains '@'
    And match response[1].username != null
