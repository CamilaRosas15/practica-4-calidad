Feature: Gestión de órdenes en GMO
  Como usuario del catálogo en línea de GMO
  Quiero revisar el detalle de mi compra
  Para verificar el resumen de mi pedido antes de pagar

  Background:
    Given estoy en la página principal de GMO
    When hago clic en el botón "Enter GMO OnLine"
    And estoy en el catálogo en línea

  Scenario Outline: Ver el resumen de la orden para un solo producto
    When agrego <Qty> unidades del ítem "<Item Name>" al pedido
    And hago clic en el botón de "Place An Order"
    Then debería ver el título de la orden como "Place Order"
    And debería ver el detalle del ítem en la orden
      | Qty   | Product Description | Delivery Status | Unit Price | Total Price   |
      | <Qty> | <Item Name>         | To Be Shipped   | <Price>    | <Total Price> |
    And debería ver los totales de la orden:
      | Product Total | Sales Tax  | Shipping & Handling | Grand Total  |
      | <Total Price> | <SalesTax> | $ 5.00              | <GrandTotal> |

    Examples:
      | Qty | Item Name               | Price    | Total Price | SalesTax  | GrandTotal  |
      | 100 | 3 Person Dome Tent      | $ 299.99 | $ 29999.00  | $ 1499.95 | $ 31503.95  |
      | 100 | External Frame Backpack | $ 179.95 | $ 17995.00  | $ 899.75  | $ 18899.75  |
      | 100	| Glacier Sun Glasses	  | $ 67.99	 | $ 6799.00   | $ 339.95  | $ 7143.95   |
      | 100	| Padded Socks            | $ 19.99	 | $ 1999.00   | $ 99.95   | $ 2103.95   |
      | 100	| Hiking Boots            |	$ 109.90 | $ 10990.00  | $ 549.50  | $ 11544.50  |
      | 100	| Back Country Shorts	  |	$ 24.95	 | $ 2495.00   | $ 124.75  | $ 2624.75   |

  Scenario: Ver el resumen de la orden con tres productos distintos
    When agrego los siguientes ítems al pedido con sus cantidades:
      | Item                    | Quantity |
      | External Frame Backpack | 100      |
      | Padded Socks            | 111      |
      | Hiking Boots            | 108      |
    And hago clic en el botón de "Place An Order"
    Then debería ver el título de la orden como "Place Order"
    And debería ver el detalle del ítem en la orden
      | Qty  | Product Description     | Unit Price | Total Price |
      | 100  | External Frame Backpack | $ 179.95   | $ 17995.00  |
      | 111  | Padded Socks            | $ 19.99    | $ 2218.89   |
      | 108  | Hiking Boots            | $ 109.90   | $ 11869.20  |
    And debería ver los totales de la orden:
      | Product Total       | $ 32083.09 |
      | Sales Tax           | $ 1604.15  |
      | Shipping & Handling | $ 5.00     |
      | Grand Total         | $ 33692.24 |

  Scenario: Ver el resumen de la orden con todos los productos y misma cantidad
    When agrego los siguientes ítems al pedido con sus cantidades:
      | Item                    | Quantity |
      | 3 Person Dome Tent      | 120      |
      | External Frame Backpack | 120      |
      | Glacier Sun Glasses     | 120      |
      | Padded Socks            | 120      |
      | Hiking Boots            | 120      |
      | Back Country Shorts     | 120      |
    And hago clic en el botón de "Place An Order"
    Then debería ver el título de la orden como "Place Order"
    And debería ver el detalle del ítem en la orden
      | Qty | Product Description     | Unit Price | Total Price |
      | 120 | 3 Person Dome Tent      | $ 299.99   | $ 35998.80  |
      | 120 | External Frame Backpack | $ 179.95   | $ 21594.00  |
      | 120 | Glacier Sun Glasses     | $ 67.99    | $ 8158.80   |
      | 120 | Padded Socks            | $ 19.99    | $ 2398.80   |
      | 120 | Hiking Boots            | $ 109.90   | $ 13188.00  |
      | 120 | Back Country Shorts     | $ 24.95    | $ 2994.00   |
    And debería ver los totales de la orden:
      | Product Total       | $ 84332.40 |
      | Sales Tax           | $ 4216.62  |
      | Shipping & Handling | $ 5.00     |
      | Grand Total         | $ 88554.02 |

  Scenario: Ver el comportamiento al ingresar una cantidad extremadamente grande
  When agrego los siguientes ítems al pedido con sus cantidades:
    | Item               | Quantity   |
    | 3 Person Dome Tent | 100000000  |
  And hago clic en el botón de "Place An Order"
  Then debería ver el título de la orden como "Place Order"
  And debería ver el detalle del ítem en la orden
    | Qty       | Product Description | Unit Price | Total Price    |
    | 100000000 | 3 Person Dome Tent  | $ 299.99   | $ 29999000000.00 |
  And debería ver los totales de la orden:
    | Product Total       | $ 29999000000.00 |
    | Sales Tax           | $ 1499950000.00   |
    | Shipping & Handling | $ 5.00            |
    | Grand Total         | $ 31498950005.00  |



