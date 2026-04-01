@Test
Feature: Get All Posts

  Background:
    * url baseUrl

    Scenario: Get ALL Posts
      Given path 'posts'
      When method GET
      Then status 200

# Vérifications
  And match response !=null
      And match response[0].id == 1
      And match response[0].userId != null


