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
    expect(page).to have_content(codigo)
    expect(page).to have_content(nombre)
    expect(page).to have_content(precio)
  end
  expect(all('input[name^="QTY_"]').size).to eq(6)
end

Then('todas las cantidades muestran {string} por defecto') do |valor|
  resettable_quantity_fields.each do |field|
    expect(find("input[name='#{field}']").value).to eq(valor)
  end
end

Then('veo el producto {string} con codigo {string} y precio {string}') do |producto, codigo, precio|
  fila = all('table tr').find { |tr| tr.has_text?(codigo) && tr.has_text?(producto) }
  expect(fila).to_not be_nil
  expect(fila).to have_content(precio)
end

Then('cada cantidad tiene validacion de solo digitos') do
  resettable_quantity_fields.each do |field|
    expect(find("input[name='#{field}']")['onblur']).to include('OnlyDigits')
  end
end
