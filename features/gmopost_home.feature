Feature: Home de GMO (http://demo.borland.com/gmopost/)
  Scenario: Mostrar titulo y mensaje de bienvenida
    Given abro la pagina principal de GMO demo
    Then veo el titulo "GMO OnLine" y el mensaje de bienvenida "Welcome to Green Mountain Outpost's OnLine Catalog!"

  Scenario: Ver botones principales disponibles
    Given abro la pagina principal de GMO demo
    Then veo los accesos "Enter GMO OnLine", "About The GMO Site" y "Browser Test Page"

  Scenario: Entrar al catalogo desde el home
    Given abro la pagina principal de GMO demo
    When presiono el boton "Enter GMO OnLine" desde el home
    Then se carga la pagina del catalogo en linea

  Scenario: Revisar la informacion del sitio
    Given abro la pagina principal de GMO demo
    When presiono el boton "About The GMO Site" desde el home
    Then veo la pagina de informacion del sitio

  Scenario: Abrir la pagina de prueba de navegadores
    Given abro la pagina principal de GMO demo
    When presiono el boton "Browser Test Page" desde el home
    Then veo la pagina de prueba de navegadores

  Scenario: Validar el enlace de contacto y la nota de demostracion
    Given abro la pagina principal de GMO demo
    Then veo el enlace de contacto por correo
    And veo la advertencia de demostracion y fecha "Last updated: July 10, 1997."
