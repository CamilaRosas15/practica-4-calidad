Feature: Ver detalles de productos en GMO
  Como usuario del catálogo en línea de GMO
  Quiero ver la información de cada producto
  Para tener mas informacion sobre los productos que puedo comprar

Background:
  Given estoy en la página principal de GMO
  When hago clic en el botón "Enter GMO OnLine"

Scenario Outline: Ver la información de un producto
  When hago clic en el producto "<nombreProducto>"
  Then debería ver el título del producto "<tituloPagina>"
  And debería ver el subtítulo "<subtitulo>"
  And debería ver el precio unitario "<precio>"
  And debería ver que el stock es "<stock>"
  And debería ver que el número de ítem es "<itemNumber>"

Examples:
  | nombreProducto           | tituloPagina          | subtitulo                               | precio    | stock | itemNumber |
  | 3 Person Dome Tent      | 3 Person Dome Tent    | Our best 3 person backpack dome tent    | $ 299.99  | 23    | 1000      |
  | External Frame Backpack | External Frame Backpack | Our most popular external frame backpack | $ 179.95  | 8     | 1001      |
  | Glacier Sun Glasses | Glacier Sun Glasses | Our best glacier sun glasses will protect you on your next expedition or when you hit the slopes. | $ 67.99  | 138     | 1002      |
  | Padded Socks | Padded Socks | Our favorite padded socks will make your next back country trek easier on your feet. | $ 19.99  | 47     | 1003      |
  | Hiking Boots | Hiking Boots | Climb any mountain with our PermaDry all leather hiking boots. | 	$ 109.90  | 32     | 1004      |
  | Back Country Shorts | Back Country Shorts | Our quick drying shorts are a customer favorite. Perfect for a day of any outdoor activity or just lounging around the camp. | 	$ 24.95  | 59     | 1005      |