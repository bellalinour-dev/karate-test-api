@Test
Feature: Get Posts By User

  Background:
    * url baseUrl

  Scenario: Get Posts for userId = 1
    Given path 'posts'
    And param userId = 1
    When method Get
    Then status 200

    And match each response[*].userId == 1

