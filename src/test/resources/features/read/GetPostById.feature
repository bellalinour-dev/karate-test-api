@Test
Feature: Get Posts By Id

  Background:
    * url baseUrl

  Scenario: Get Posts with Id 1
    Given path 'posts', 1
    When method GET
    Then status 200

    #Verifications
    And match response.id == 1
    And match response.userId != null
    And match response.title != null
    And match response.body != null