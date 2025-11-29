@gmopost
Feature: Pagina Browser Test de GMO (http://demo.borland.com/gmopost/browser-test.htm)
  Background:
    Given abro la pagina de prueba de navegadores de GMO
    And veo la cabecera "All Browsers Are Not Created Equal"

  Scenario: Mostrar cabecera y recursos graficos
    Then veo los iconos de navegadores y tecnologias
    And veo el texto animado de advertencia
    And veo el enlace de contacto por correo

  Scenario Outline: Navegar a recursos embebidos
    When abro el enlace de "<destino>"
    Then <pagina_destino>
    And regreso a la pagina de prueba de navegadores
    Examples:
      | destino        | pagina_destino                           |
      | Java Applet    | se muestra la pagina de Java Applet      |
      | ActiveX        | se muestra la pagina de ActiveX Components |

  Scenario: Verificar el boton de alineacion y su alerta
    When activo el boton de alineacion lateral
    Then veo el mensaje de alerta de alineacion y permanezco en la pagina de prueba
