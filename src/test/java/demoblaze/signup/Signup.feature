Feature: Pruebas del servicio REST de Signup
  Background:
    * url baseUrl
    * path 'signup'
    * header Accept = 'application/json'

  Scenario: 1. Crear un nuevo usuario en signup
    # Función para generar un usuario aleatorio
    * def randomString = function(s){ return java.util.UUID.randomUUID().toString().substring(0,8) }
    * def uniqueUser = 'nuevoUser_' + randomString()
    * def validPayload = { "username": "#(uniqueUser)", "password": "Password123!" }

    Given request validPayload
    When method POST
    # Karate valida automáticamente los códigos de estado. Esperamos un 200 OK.
    Then status 200
    * print 'Usuario creado exitosamente. Salida:', response

  Scenario: 2. Intentar crear un usuario ya existente
    # Usamos un usuario que sabemos que ya está en la base de datos
    * def existingPayload = { "username": "admin", "password": "admin" }

    Given request existingPayload
    When method POST
    # Generalmente las APIs responden con un error (ej. 400 o 200 con un mensaje de error interno)
    Then status 200
    # Verificamos que la respuesta contenga el mensaje de error de Demoblaze
    And match response.errorMessage == "This user already exist."
    * print 'Intento fallido validado correctamente. Salida:', response