Feature: Compra en GMO demo (http://demo.borland.com/gmopost/)
  Scenario: Ver el catalogo y sus 6 productos
    Given abro la pagina principal de GMO demo
    When ingreso al catalogo en linea
    Then veo los 6 productos con su campo de cantidad

  Scenario: Agregar 2 carpas y ver el resumen del pedido
    Given estoy en el catalogo en linea de GMO
    When agrego 2 "3 Person Dome Tent" al carrito y envio el pedido
    Then el resumen muestra "3 Person Dome Tent" con cantidad 2 y total de producto "$ 599.98"

  Scenario: Calcular el total de 3 lentes Glacier
    Given estoy en el catalogo en linea de GMO
    When agrego 3 "Glacier Sun Glasses" al carrito y envio el pedido
    Then el total general mostrado es "$ 219.17"

  Scenario: Completar el checkout con datos de prueba
    Given tengo 1 "3 Person Dome Tent" en el resumen del pedido
    When completo el formulario de envio y pago con datos de ejemplo
    Then veo la pagina de confirmacion con el mensaje de agradecimiento
