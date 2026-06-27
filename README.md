# Proyecto de Automatización de APIs - Demoblaze

Este proyecto realiza pruebas automatizadas sobre la API de **Demoblaze** utilizando **Karate DSL**, **JUnit 5** y **Gradle**. Incluye reportes automáticos de Karate y soporte para Allure Reports.

## 🚀 Requisitos Previos

*   **Java JDK**: 22 (Configurado para ser compatible con Gradle 8.8).
*   **Gradle**: 8.8 (Gestionado a través del `gradlew` incluido).
*   **IDE**: IntelliJ IDEA o Android Studio (Recomendado).

## 📁 Estructura del Proyecto

```text
demoblaze-api-tests/
├── src/test/java/
│   ├── demoblaze/
│   │   ├── login/
│   │   │   └── Login.feature    # Escenarios de Login
│   │   ├── signup/
│   │   │   └── Signup.feature   # Escenarios de Registro
│   │   └── DemoblazeTest.java   # Runner principal (JUnit 5)
│   └── karate-config.js         # Configuración global (Base URL, Timeouts)
├── build.gradle                 # Configuración de dependencias y tareas
└── README.md                    # Documentación
```

## 🛠️ Configuración Realizada

1.  **Compatibilidad Java 22**: Se ajustó la versión de Gradle a la **8.8** y se actualizaron las dependencias de `junit-platform-launcher` para evitar errores de ejecución.
2.  **Karate DSL**: Utiliza la versión `1.5.2` para pruebas de servicios REST.
3.  **Apertura Automática de Reportes**: El archivo `build.gradle` contiene una tarea que abre el reporte HTML de Karate automáticamente al finalizar los tests.
4.  **Allure Reports**: Configurado para generar reportes visuales avanzados.

## 🏃 Ejecución de Pruebas

### Desde la Terminal (Recomendado)

Ejecuta todas las pruebas y abre el reporte de Karate:
```bash
./gradlew clean test
```

### Desde el IDE
1.  Navega a `src/test/java/demoblaze/DemoblazeTest.java`.
2.  Haz clic derecho en el archivo o en el método `testAll()`.
3.  Selecciona **Run 'DemoblazeTest'**.

## 📊 Reportes

### 1. Karate HTML Report (Automático)
Al terminar la ejecución con `./gradlew test`, se abrirá automáticamente en tu navegador el archivo:
`build/karate-reports/karate-summary.html`

### 2. Allure Report
Para ver el reporte gráfico detallado de Allure, ejecuta:
```bash
./gradlew allureServe
```

## 📝 Notas de Desarrollo
*   **Base URL**: `https://api.demoblaze.com` (Definida en `karate-config.js`).
*   **Variables**: Se utilizan funciones de JavaScript dentro de los `.feature` para generar usuarios únicos (`randomString`) y evitar conflictos de datos.
*   **Validaciones**: Se realizan aserciones sobre códigos de estado (200 OK) y mensajes de error específicos de la API.

---
**Desarrollado por: John Eliseo Robles Alba**
