@gmopost
Feature: Catalogo en linea de GMO (http://demo.borland.com/gmopost/online-catalog.htm)
  Background:
    Given estoy en el catalogo en linea de GMO

  Scenario: Ver todos los productos con sus codigos y precios
    Then veo los productos disponibles con sus codigos y precios
    And los botones de accion del catalogo estan disponibles

  Scenario Outline: Validar precio y codigo por producto
    Then veo el producto "<producto>" con codigo "<codigo>" y precio "<precio>"
    And todas las cantidades muestran "0" por defecto
    Examples:
      | codigo | producto                | precio    |
      | 1000   | 3 Person Dome Tent      | $ 299.99  |
      | 1001   | External Frame Backpack | $ 179.95  |
      | 1002   | Glacier Sun Glasses     | $ 67.99   |
      | 1003   | Padded Socks            | $ 19.99   |
      | 1004   | Hiking Boots            | $ 109.90  |
      | 1005   | Back Country Shorts     | $ 24.95   |

  Scenario: Validar que las cantidades inician en cero y solo permiten numeros
    Then todas las cantidades muestran "0" por defecto
    And cada cantidad tiene validacion de solo digitos
    And los botones de accion del catalogo estan disponibles

  Scenario: Impedir enviar un pedido vacio desde el catalogo
    When intento enviar el pedido sin seleccionar cantidades
    Then aparece el aviso de pedido vacio y sigo en el catalogo
    And todas las cantidades muestran "0" por defecto

  Scenario: Restablecer el formulario del catalogo
    When marco cantidades de ejemplo y restablezco el formulario
    Then todas las cantidades vuelven a "0"
    And los botones de accion del catalogo estan disponibles

  Scenario: Enviar 2 pares de medias y ver el resumen con totales
    When agrego 2 "Padded Socks" al carrito y envio el pedido
    Then el resumen muestra "Padded Socks" con cantidad 2 y total de producto "$ 39.98"
    And el detalle del pedido muestra subtotal "$ 39.98", impuesto "$ 2.00", envio "$ 5.00" y total "$ 46.98"
