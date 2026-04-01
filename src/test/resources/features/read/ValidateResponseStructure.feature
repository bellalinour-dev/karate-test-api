@Test
Feature: Validate Response Structure

  Background:
    * url baseUrl
    * def postShema = read('classpath:features/data/posts-schema.json')

  Scenario: Validate Posts schema
    Given path 'posts', 1
    When method GET
    Then status 200

    And match response == postShema

