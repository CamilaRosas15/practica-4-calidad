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
  expect(page).to have_button(enter_text)
  expect(page).to have_button(about_text)
  expect(page).to have_button(browser_text)
end

When('reviso los accesos principales del home') do
  expect(page).to have_content('GMO OnLine')
  expect(page).to have_selector('input[value="Enter GMO OnLine"]')
end

When('ingreso al catalogo en linea') do
  click_button('Enter GMO OnLine')
end

Given('estoy en el catalogo en linea de GMO') do
  step 'abro la pagina principal de GMO demo'
  step 'ingreso al catalogo en linea'
end

Then('veo los 6 productos con su campo de cantidad') do
  expect(all('input[name^="QTY_"]').size).to eq(6)
  expect(page).to have_content('3 Person Dome Tent')
  expect(page).to have_content('External Frame Backpack')
  expect(page).to have_content('Glacier Sun Glasses')
  expect(page).to have_content('Padded Socks')
  expect(page).to have_content('Hiking Boots')
  expect(page).to have_content('Back Country Shorts')
end

When('agrego {int} {string} al carrito y envio el pedido') do |qty, item_name|
  field_name = quantity_field_for(item_name)
  fill_in(field_name, with: qty)
  click_button('Place An Order')
end

When('agrego {int} {string} y {int} {string} al carrito y envio el pedido') do |qty1, item1, qty2, item2|
  fill_in(quantity_field_for(item1), with: qty1)
  fill_in(quantity_field_for(item2), with: qty2)
  click_button('Place An Order')
end

Then('el resumen muestra {string} con cantidad {int} y total de producto {string}') do |item_name, qty, total|
  expect(page).to have_content(item_name)
  expect(page).to have_content(qty.to_s)
  expect(page).to have_content(total)
end

Then('el total general mostrado es {string}') do |grand_total|
  expect(page).to have_content('Grand Total')
  expect(page).to have_content(grand_total)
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
  expect(@alert_text).to eq('Please Order Something First')
  expect(page.current_url).to match(/online-catalog\.htm/)
  expect(page).to have_content('These are the items currently available')
end

When('marco cantidades de ejemplo y restablezco el formulario') do
  resettable_quantity_fields.each_with_index do |field, index|
    fill_in(field, with: index + 1)
  end
  click_button('Reset Form')
end

Then('todas las cantidades vuelven a {string}') do |expected_value|
  resettable_quantity_fields.each do |field|
    expect(find("input[name='#{field}']").value).to eq(expected_value)
  end
end

Then('los botones de accion del catalogo estan disponibles') do
  expect(page).to have_button('Place An Order', disabled: false)
  expect(page).to have_button('Reset Form', disabled: false)
end

Then('el detalle del pedido muestra subtotal {string}, impuesto {string}, envio {string} y total {string}') do |subtotal, tax, shipping, grand_total|
  expect(page).to have_content('Product Total')
  expect(page).to have_content(subtotal)
  expect(page).to have_content(tax)
  expect(page).to have_content('Shipping')
  expect(page).to have_content(shipping)
  expect(page).to have_content('Grand Total')
  expect(page).to have_content(grand_total)
end

When('completo el formulario de envio y pago con datos de ejemplo') do
  click_button('Proceed With Order')

  fill_in('billName', with: 'Test User')
  fill_in('billAddress', with: '123 Main St')
  fill_in('billCity', with: 'Cochabamba')
  fill_in('billState', with: 'CB')
  fill_in('billZipCode', with: '00000')
  fill_in('billPhone', with: '5551234567')
  fill_in('billEmail', with: 'test@example.com')

  select('Visa', from: 'CardType')
  fill_in('CardNumber', with: '4111111111111111')
  fill_in('CardDate', with: '12/25')

  check('shipSameAsBill') if page.has_unchecked_field?('shipSameAsBill')
  click_button('Place The Order')
end

Then('veo la pagina de confirmacion con el mensaje de agradecimiento') do
  expect(page).to have_content('Thank you for shopping with Green Mountain Outpost')
end
