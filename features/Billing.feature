Feature: Gestión de facturación en GMO
  Como usuario del catálogo en línea de GMO
  Quiero completar mis datos de facturación y envío
  Para poder procesar correctamente el pago de mi pedido

  Background:
    Given estoy en la página principal de GMO
    When hago clic en el botón "Enter GMO OnLine"
    And agrego 1 unidades del ítem "3 Person Dome Tent" al pedido
    And hago clic en el botón de "Place An Order"
    And hago clic en el botón "Proceed With Order"
    Then debería ver el titulo de Billing Information

  Scenario: Completar correctamente los datos de facturación y envío
    When lleno la información de facturación:
      | Campo          | Valor             |
      | Name           | John Doe          |
      | Address        | 123 Main St.      |
      | City           | New York          |
      | State          | NY                |
      | Zip            | 10001             |
      | Phone          | 555-123-4567      |
      | E-mail         | john@email.com    |
      | Credit Card    | American Express  |
      | Card Number    | 1234-1234-1234-1234 |
      | Expiration     | 12/25             |
    And lleno la información de envío:
      | Campo   | Valor        |
      | Name    | John Doe     |
      | Address | 123 Main St. |
      | City    | New York     |
      | State   | NY           |
      | Zip     | 10001        |
      | Phone   | 555-123-4567 |
    And hago clic en el botón "Place The Order"
    Then debería ver la confirmación de la orden
