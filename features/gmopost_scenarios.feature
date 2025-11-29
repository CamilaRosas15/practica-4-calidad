@gmopost @smoke
Feature: Smoke test de GMO demo (http://demo.borland.com/gmopost/)
  Background:
    Given abro la pagina principal de GMO demo
    And veo la advertencia de demostracion y fecha "Last updated: July 10, 1997."

  Scenario: Validar la pagina de inicio y sus accesos rapidos
    When reviso los accesos principales del home
    Then veo los accesos "Enter GMO OnLine", "About The GMO Site" y "Browser Test Page"
    And veo el enlace de contacto por correo

  Scenario: Ver el catalogo y sus 6 productos con datos visibles
    When ingreso al catalogo en linea
    Then veo los 6 productos con su campo de cantidad
    And veo los productos disponibles con sus codigos y precios
    And todas las cantidades muestran "0" por defecto
    And los botones de accion del catalogo estan disponibles

  Scenario: No permitir enviar un pedido vacio
    When ingreso al catalogo en linea
    And intento enviar el pedido sin seleccionar cantidades
    Then aparece el aviso de pedido vacio y sigo en el catalogo
    And todas las cantidades muestran "0" por defecto

  Scenario: Restablecer el formulario limpia todas las cantidades
    When ingreso al catalogo en linea
    And marco cantidades de ejemplo y restablezco el formulario
    Then todas las cantidades vuelven a "0"
    And los botones de accion del catalogo estan disponibles

  Scenario Outline: Calcular totales individuales
    When ingreso al catalogo en linea
    And agrego <cantidad> "<producto>" al carrito y envio el pedido
    Then el resumen muestra "<producto>" con cantidad <cantidad> y total de producto "<total_producto>"
    And el total general mostrado es "<total_general>"
    Examples:
      | cantidad | producto               | total_producto | total_general |
      | 1        | 3 Person Dome Tent     | $ 299.99       | $ 319.99      |
      | 3        | Glacier Sun Glasses    | $ 203.97       | $ 219.17      |
      | 2        | Padded Socks           | $ 39.98        | $ 46.98       |

  Scenario: Calcular totales con carpa y mochila
    When ingreso al catalogo en linea
    And agrego 1 "3 Person Dome Tent" y 1 "External Frame Backpack" al carrito y envio el pedido
    Then el detalle del pedido muestra subtotal "$ 479.94", impuesto "$ 24.00", envio "$ 5.00" y total "$ 508.94"

  Scenario: Completar el checkout con datos de prueba
    Given tengo 1 "3 Person Dome Tent" en el resumen del pedido
    When completo el formulario de envio y pago con datos de ejemplo
    Then veo la pagina de confirmacion con el mensaje de agradecimiento
