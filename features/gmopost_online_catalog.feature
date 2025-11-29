Feature: Catalogo en linea de GMO (http://demo.borland.com/gmopost/online-catalog.htm)
  Scenario: Ver todos los productos con sus codigos y precios
    Given estoy en el catalogo en linea de GMO
    Then veo los productos disponibles con sus codigos y precios

  Scenario: Validar que las cantidades inician en cero y solo permiten numeros
    Given estoy en el catalogo en linea de GMO
    Then todas las cantidades muestran "0" por defecto
    And cada cantidad tiene validacion de solo digitos

  Scenario: Impedir enviar un pedido vacio desde el catalogo
    Given estoy en el catalogo en linea de GMO
    When intento enviar el pedido sin seleccionar cantidades
    Then aparece el aviso de pedido vacio y sigo en el catalogo

  Scenario: Restablecer el formulario del catalogo
    Given estoy en el catalogo en linea de GMO
    When marco cantidades de ejemplo y restablezco el formulario
    Then todas las cantidades vuelven a "0"

  Scenario: Enviar 2 pares de medias y ver el resumen con totales
    Given estoy en el catalogo en linea de GMO
    When agrego 2 "Padded Socks" al carrito y envio el pedido
    Then el resumen muestra "Padded Socks" con cantidad 2 y total de producto "$ 39.98"
    And el detalle del pedido muestra subtotal "$ 39.98", impuesto "$ 2.00", envio "$ 5.00" y total "$ 46.98"
