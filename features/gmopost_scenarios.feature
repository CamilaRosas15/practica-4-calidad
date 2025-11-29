Feature: Smoke test de GMO demo (http://demo.borland.com/gmopost/)
  Scenario: Validar la pagina de inicio y sus accesos rapidos
    Given abro la pagina principal de GMO demo
    Then veo los accesos "Enter GMO OnLine", "About The GMO Site" y "Browser Test Page"

  Scenario: Ver el catalogo y sus 6 productos
    Given abro la pagina principal de GMO demo
    When ingreso al catalogo en linea
    Then veo los 6 productos con su campo de cantidad

  Scenario: No permitir enviar un pedido vacio
    Given estoy en el catalogo en linea de GMO
    When intento enviar el pedido sin seleccionar cantidades
    Then aparece el aviso de pedido vacio y sigo en el catalogo

  Scenario: Restablecer el formulario limpia todas las cantidades
    Given estoy en el catalogo en linea de GMO
    When marco cantidades de ejemplo y restablezco el formulario
    Then todas las cantidades vuelven a "0"

  Scenario: Agregar 2 carpas y ver el resumen del pedido
    Given estoy en el catalogo en linea de GMO
    When agrego 2 "3 Person Dome Tent" al carrito y envio el pedido
    Then el resumen muestra "3 Person Dome Tent" con cantidad 2 y total de producto "$ 599.98"

  Scenario: Calcular el total de 3 lentes Glacier
    Given estoy en el catalogo en linea de GMO
    When agrego 3 "Glacier Sun Glasses" al carrito y envio el pedido
    Then el total general mostrado es "$ 219.17"

  Scenario: Calcular totales con carpa y mochila
    Given estoy en el catalogo en linea de GMO
    When agrego 1 "3 Person Dome Tent" y 1 "External Frame Backpack" al carrito y envio el pedido
    Then el detalle del pedido muestra subtotal "$ 479.94", impuesto "$ 24.00", envio "$ 5.00" y total "$ 508.94"

  Scenario: Completar el checkout con datos de prueba
    Given tengo 1 "3 Person Dome Tent" en el resumen del pedido
    When completo el formulario de envio y pago con datos de ejemplo
    Then veo la pagina de confirmacion con el mensaje de agradecimiento
