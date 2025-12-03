Then('veo los productos disponibles con sus codigos y precios') do
  productos = [
    ['1000', '3 Person Dome Tent', '$ 299.99'],
    ['1001', 'External Frame Backpack', '$ 179.95'],
    ['1002', 'Glacier Sun Glasses', '$ 67.99'],
    ['1003', 'Padded Socks', '$ 19.99'],
    ['1004', 'Hiking Boots', '$ 109.90'],
    ['1005', 'Back Country Shorts', '$ 24.95']
  ]

  productos.each do |codigo, nombre, precio|
    fila = find(:xpath, "//tr[td[normalize-space()='#{codigo}'] and td[a/strong[contains(normalize-space(), '#{nombre}')]]]")
    fila.find('td', text: precio)
  end
  all(:xpath, "//input[starts-with(@name,'QTY_')]", count: 6)
end

Then('todas las cantidades muestran {string} por defecto') do |valor|
  resettable_quantity_fields.each_with_index do |field, index|
    input = if index.even?
              find(:css, "input[name='#{field}'][value='#{valor}']")
            else
              find(:xpath, "//input[@name='#{field}' and @value='#{valor}']")
            end
  end
end

Then('veo el producto {string} con codigo {string} y precio {string}') do |producto, codigo, precio|
  fila = find(:xpath, "//tr[td[normalize-space()='#{codigo}'] and td[a/strong[contains(normalize-space(), '#{producto}')]]]")
  fila.find('td', text: precio)
end

Then('cada cantidad tiene validacion de solo digitos') do
  resettable_quantity_fields.each_with_index do |field, index|
    input = if index.even?
              find(:css, "input[name='#{field}'][onblur*='OnlyDigits']")
            else
              find(:xpath, "//input[@name='#{field}' and contains(@onblur, 'OnlyDigits')]")
            end
  end
end
