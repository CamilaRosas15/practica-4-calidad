Feature: Pagina Browser Test de GMO (http://demo.borland.com/gmopost/browser-test.htm)
  Scenario: Mostrar cabecera y recursos graficos
    Given abro la pagina de prueba de navegadores de GMO
    Then veo la cabecera "All Browsers Are Not Created Equal"
    And veo los iconos de navegadores y tecnologias
    And veo el texto animado de advertencia

  Scenario: Abrir el ejemplo de Java Applet
    Given abro la pagina de prueba de navegadores de GMO
    When abro el enlace de Java Applet
    Then se muestra la pagina de Java Applet

  Scenario: Abrir la pagina de ActiveX
    Given abro la pagina de prueba de navegadores de GMO
    When abro el enlace de ActiveX
    Then se muestra la pagina de ActiveX Components

  Scenario: Verificar el boton de alineacion y su alerta
    Given abro la pagina de prueba de navegadores de GMO
    When activo el boton de alineacion lateral
    Then veo el mensaje de alerta de alineacion y permanezco en la pagina de prueba
