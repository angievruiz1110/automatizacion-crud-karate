Feature: Realizar CRUD

  Background:
    * def settings = read('classpath:appsetting.json')
    * url settings.endpoint.url
    * header Content-Type = 'application/json; charset=UTF-8'

  @create
  Scenario:Realizar una creacion
    Given path 'posts'
    And request { title: 'foo', body: 'bar', userId: 1 }
    When method post
    Then status 201
    And match response.title == 'foo'
    And match response.body == 'bar'
    And match response.userId == 1
    And print response

  @update
  Scenario: Realizar una actualizacion
    Given path 'posts', 1
    And request { id: 1, title: 'actualizar', body: 'bar', userId: 1 }
    When method put
    Then status 200
    And match response.id == 1
    And match response.title == 'actualizar'
    And match response.body == 'bar'
    And match response.userId == 1
    And print 'Respuesta de UPDATE:', response

  @deleted
  Scenario: Realizar la eliminacion
    Given path 'posts', 1
    When method delete
    Then status 200
    And print 'Recurso eliminado:'

  @select
  Scenario: Realizar una consulta
    Given path 'posts'
    And param userId = 1
    When method get
    Then status 200
    And match each response[*].userId == 1
    And print 'Posts filtrados:', response
