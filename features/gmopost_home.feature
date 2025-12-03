@gmopost
Feature: Home de GMO (http://demo.borland.com/gmopost/)
  Background:
    Given abro la pagina principal de GMO demo
    And veo la advertencia de demostracion y fecha "Last updated: July 10, 1997."

  Scenario: Mostrar titulo y mensaje de bienvenida con leyenda
    Then veo el titulo "GMO OnLine" y el mensaje de bienvenida "Welcome to Green Mountain Outpost's OnLine Catalog!"
    And veo el enlace de contacto por correo

  Scenario Outline: Ver botones principales disponibles y navegación
    When presiono el boton "<boton>" desde el home
    Then <resultado>
    And regreso al home de GMO
    Examples:
      | boton              | resultado                                   |
      | Enter GMO OnLine   | se carga la pagina del catalogo en linea    |
      | About The GMO Site | veo la pagina de informacion del sitio      |
      | Browser Test Page  | veo la pagina de prueba de navegadores      |

  Scenario: Validar footer de sitio demo
    Then veo el enlace de contacto por correo
    And veo la advertencia de demostracion y fecha "Last updated: July 10, 1997."
