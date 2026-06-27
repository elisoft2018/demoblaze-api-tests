Feature: Pruebas del servicio REST de Login

  Scenario: 3. Usuario y password correcto en login
    # Primero creamos un usuario dinámico para garantizar credenciales válidas
    * def randomString = function(s){ return java.util.UUID.randomUUID().toString().substring(0,8) }
    * def testUser = 'testLogin_' + randomString()
    * def testPass = 'TestPass123!'
    * def signupPayload = { "username": "#(testUser)", "password": "#(testPass)" }

    # Registramos el usuario
    Given url baseUrl
    And path 'signup'
    And header Accept = 'application/json'
    And request signupPayload
    When method POST
    Then status 200

    # Hacemos login con el usuario recién creado
    Given url baseUrl
    And path 'login'
    And header Accept = 'application/json'
    And request { "username": "#(testUser)", "password": "#(testPass)" }
    When method POST
    Then status 200
    # La API devuelve un String plano con el token. Validamos que contenga el prefijo esperado.
    And match response contains 'Auth_token:'
    * print 'Login exitoso. Respuesta recibida:', response

  Scenario: 4. Usuario y password incorrecto en login
    Given url baseUrl
    And path 'login'
    And header Accept = 'application/json'
    And request { "username": "usuarioQueNoExiste99", "password": "wrongPassword" }
    When method POST
    Then status 200
    And match response.errorMessage == "User does not exist."
    * print 'Login rechazado correctamente. Salida:', response
