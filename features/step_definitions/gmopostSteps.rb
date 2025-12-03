def quantity_field_for(item_name)
  case item_name
  when '3 Person Dome Tent' then 'QTY_TENTS'
  when 'External Frame Backpack' then 'QTY_BACKPACKS'
  when 'Glacier Sun Glasses' then 'QTY_GLASSES'
  when 'Padded Socks' then 'QTY_SOCKS'
  when 'Hiking Boots' then 'QTY_BOOTS'
  when 'Back Country Shorts' then 'QTY_SHORTS'
  else
    raise "Producto no manejado en los pasos: #{item_name}"
  end
end

def resettable_quantity_fields
  %w[QTY_TENTS QTY_BACKPACKS QTY_GLASSES QTY_SOCKS QTY_BOOTS QTY_SHORTS]
end

Given('abro la pagina principal de GMO demo') do
  visit('http://demo.borland.com/gmopost/')
end

Then('veo los accesos {string}, {string} y {string}') do |enter_text, about_text, browser_text|
  find(:xpath, "//input[@value='#{enter_text}']")
  find(:css, %(input[name="bAbout"][value="#{about_text}"]))
  find(:xpath, "//input[@value='#{browser_text}']")
end

When('reviso los accesos principales del home') do
  find(:xpath, "//h1[.//font[contains(normalize-space(), 'GMO OnLine')]]")
  find(:css, 'input[name="bSubmit"][value="Enter GMO OnLine"]')
end

When('ingreso al catalogo en linea') do
  find(:xpath, "//input[@value='Enter GMO OnLine']").click
end

Given('estoy en el catalogo en linea de GMO') do
  step 'abro la pagina principal de GMO demo'
  step 'ingreso al catalogo en linea'
end

Then('veo los 6 productos con su campo de cantidad') do
  all(:css, 'input[name^="QTY_"]', count: 6)
  find(:xpath, "//tr[td[normalize-space()='1000']]//strong[contains(normalize-space(), '3 Person Dome Tent')]")
  find(:css, 'tr td a', text: 'External Frame Backpack')
  find(:xpath, "//tr[td[normalize-space()='1002']]//strong[contains(normalize-space(), 'Glacier Sun Glasses')]")
  find(:css, 'td', text: 'Padded Socks', match: :first)
  find(:xpath, "//td[normalize-space()='Hiking Boots']")
  find(:css, 'td', text: 'Back Country Shorts', match: :first)
end

When('agrego {int} {string} al carrito y envio el pedido') do |qty, item_name|
  field_name = quantity_field_for(item_name)
  find(:xpath, "//input[@name='#{field_name}']").set(qty)
  find(:css, 'input[name="bSubmit"][value="Place An Order"]').click
end

When('agrego {int} {string} y {int} {string} al carrito y envio el pedido') do |qty1, item1, qty2, item2|
  find(:css, "input[name='#{quantity_field_for(item1)}']").set(qty1)
  find(:xpath, "//input[@name='#{quantity_field_for(item2)}']").set(qty2)
  find(:css, 'input[name="bSubmit"][value="Place An Order"]').click
end

Then('el resumen muestra {string} con cantidad {int} y total de producto {string}') do |item_name, qty, total|
  fila = find(:xpath, "//tr[td[normalize-space()='#{qty}'] and td[a/strong[contains(normalize-space(), '#{item_name}')]]]")
  fila.find(:xpath, ".//td[contains(normalize-space(), '#{total}')]", match: :first)
end

Then('el total general mostrado es {string}') do |grand_total|
  find(:xpath, "//tr[td/strong[contains(normalize-space(), 'Grand Total')]]/td/strong[contains(normalize-space(), '#{grand_total}')]")
end

Given('tengo {int} {string} en el resumen del pedido') do |qty, item_name|
  step 'estoy en el catalogo en linea de GMO'
  step "agrego #{qty} \"#{item_name}\" al carrito y envio el pedido"
end

When('intento enviar el pedido sin seleccionar cantidades') do
  click_button('Place An Order')
  @alert_text = page.driver.browser.switch_to.alert.text
  page.driver.browser.switch_to.alert.accept
end

Then('aparece el aviso de pedido vacio y sigo en el catalogo') do
  raise "Alerta incorrecta: #{@alert_text}" unless @alert_text == 'Please Order Something First'
  raise "URL incorrecta: #{page.current_url}" unless page.current_url.match(/online-catalog\.htm/)
  find('body', text: 'These are the items currently available')
end

When('marco cantidades de ejemplo y restablezco el formulario') do
  resettable_quantity_fields.each_with_index do |field, index|
    fill_in(field, with: index + 1)
  end
  click_button('Reset Form')
end

Then('todas las cantidades vuelven a {string}') do |expected_value|
  resettable_quantity_fields.each do |field|
    find("input[name='#{field}'][value='#{expected_value}']")
  end
end

Then('los botones de accion del catalogo estan disponibles') do
  find(:css, 'input[type="submit"][value="Place An Order"]', visible: :all)
  find(:xpath, "//input[@type='reset' and @value='Reset Form']", visible: :all)
  # Implicitly verified by finding them, but to check disabled state if needed:
  # find(..., disabled: false) is default for interactions, but here we just check existence and state
  # If we want to ensure they are NOT disabled:
  raise "Place Order button is disabled" if find(:css, 'input[type="submit"][value="Place An Order"]', visible: :all).disabled?
  raise "Reset Form button is disabled" if find(:xpath, "//input[@type='reset' and @value='Reset Form']", visible: :all).disabled?
end

Then('el detalle del pedido muestra subtotal {string}, impuesto {string}, envio {string} y total {string}') do |subtotal, tax, shipping, grand_total|
  find(:xpath, "//tr[td[contains(normalize-space(), 'Product Total')]]/td[contains(normalize-space(), '#{subtotal}')]", match: :first)
  find(:xpath, "//tr[td[contains(normalize-space(), 'Sales Tax')]]/td[contains(normalize-space(), '#{tax}')]", match: :first)
  find(:xpath, "//tr[td[contains(normalize-space(), 'Shipping')]]/td[contains(normalize-space(), '#{shipping}')]", match: :first)
  find(:xpath, "//tr[td/strong[contains(normalize-space(), 'Grand Total')]]/td/strong[contains(normalize-space(), '#{grand_total}')]", match: :first)
end

When('completo el formulario de envio y pago con datos de ejemplo') do
  click_button('Proceed With Order')

  find(:css, 'input[name="billName"]').set('Test User')
  find(:xpath, "//input[@name='billAddress']").set('123 Main St')
  find(:css, 'input[name="billCity"]').set('Cochabamba')
  find(:xpath, "//input[@name='billState']").set('CB')
  find(:css, 'input[name="billZipCode"]').set('00000')
  find(:xpath, "//input[@name='billPhone']").set('5551234567')
  find(:css, 'input[name="billEmail"]').set('test@example.com')

  find(:css, 'select[name="CardType"] option', text: 'Visa').select_option
  find(:xpath, "//input[@name='CardNumber']").set('4111111111111111')
  find(:css, 'input[name="CardDate"]').set('12/25')

  check('shipSameAsBill') if page.has_unchecked_field?('shipSameAsBill')
  find(:css, 'input[name="bSubmit"][value="Place The Order"]').click
end

Then('veo la pagina de confirmacion con el mensaje de agradecimiento') do
  find('body', text: 'Thank you for shopping with Green Mountain Outpost')
end
