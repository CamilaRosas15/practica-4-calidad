Given('abro la pagina principal de GMO demo') do
  visit('http://demo.borland.com/gmopost/')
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
  field_name = case item_name
               when '3 Person Dome Tent' then 'QTY_TENTS'
               when 'External Frame Backpack' then 'QTY_BACKPACKS'
               when 'Glacier Sun Glasses' then 'QTY_GLASSES'
               when 'Padded Socks' then 'QTY_SOCKS'
               when 'Hiking Boots' then 'QTY_BOOTS'
               when 'Back Country Shorts' then 'QTY_SHORTS'
               else
                 raise "Producto no manejado en los pasos: #{item_name}"
               end
  fill_in(field_name, with: qty)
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
