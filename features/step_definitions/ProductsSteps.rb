# Given('estoy en la página principal de GMO') do
#   page.driver.browser.manage.window.maximize
#   # Ajusta esta URL si tu magíster usa otra
#   visit('http://demo.borland.com/gmopost/')
# end

# When('hago clic en el botón {string}') do |button_text|
#   click_button(button_text)
# end

When('hago clic en el producto {string}') do |nombre_producto|
  click_link(nombre_producto)
end

Then('debería ver el título del producto {string}') do |titulo_esperado|
  titulo_ui = find(:xpath, "//h2/a[normalize-space(text())='#{titulo_esperado}']")
  texto = titulo_ui.text.strip
  if texto != titulo_esperado
    raise "El título debería ser '#{titulo_esperado}', pero fue '#{texto}'"
  end
end

Then('debería ver el subtítulo {string}') do |subtitulo_esperado|
  subtitulo_ui = find(:xpath, "//p/font/em[normalize-space(text())='#{subtitulo_esperado}']")
  texto = subtitulo_ui.text.strip
  if texto != subtitulo_esperado
    raise "El subtítulo debería ser '#{subtitulo_esperado}', pero fue '#{texto}'"
  end
end

Then('debería ver el precio unitario {string}') do |precio_esperado|
  precio = find(:xpath, "//td[normalize-space(text())='#{precio_esperado}']")
  texto = precio.text.strip
  if texto != precio_esperado
    raise "El subtítulo debería ser '#{precio_esperado}', pero fue '#{texto}'"
  end
end

Then('debería ver que el stock es {string}') do |stock_esperado|
  stock = find(:xpath, "//td[normalize-space(text())='#{stock_esperado}']")
  texto = stock.text.strip
  if texto != stock_esperado
    raise "El subtítulo debería ser '#{stock_esperado}', pero fue '#{texto}'"
  end
end

Then('debería ver que el número de ítem es {string}') do |numero_item_esperado|
  numero_item = find(:xpath, "//td[normalize-space(text())='#{numero_item_esperado}']")
  texto = numero_item.text.strip
  if texto != numero_item_esperado
    raise "El subtítulo debería ser '#{numero_item_esperado}', pero fue '#{texto}'"
  end
end