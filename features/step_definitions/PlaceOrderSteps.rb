When('estoy en el catálogo en línea') do
  expect(page.current_url).to match(/online-catalog\.htm/)
end

def set_item_quantity(item_name, qty)
  case item_name
  when "3 Person Dome Tent"
    fill_in 'QTY_TENTS', with: qty
  when "External Frame Backpack"
    fill_in 'QTY_BACKPACKS', with: qty
  when "Glacier Sun Glasses"
    fill_in 'QTY_GLASSES', with: qty
  when "Padded Socks"
    fill_in 'QTY_SOCKS', with: qty
  when "Hiking Boots"
    fill_in 'QTY_BOOTS', with: qty
  when "Back Country Shorts"
    fill_in 'QTY_SHORTS', with: qty
  else
    raise "No conozco el campo QTY para el ítem: #{item_name}"
  end
end

# When agrego <Qty> unidades del ítem "<Item Name>" al pedido
When(/^agrego (\d+) unidades del ítem "([^"]*)" al pedido$/) do |qty, item_name|
  set_item_quantity(item_name, qty)
end

# When agrego los siguientes ítems al pedido con sus cantidades:
When('agrego los siguientes ítems al pedido con sus cantidades:') do |table|
  table.hashes.each do |row|
    item_name = row['Item']
    qty       = row['Quantity']
    set_item_quantity(item_name, qty)
  end
end

When('hago clic en el botón de {string}') do |button_text|
  find("input[type='submit'][name='bSubmit'][value='#{button_text}']").click
  #find(:css, "input[type='submit'][name='bSubmit'][value='#{button_text}']").click
end

Then('debería ver el título de la orden como {string}') do |titulo_esperado|
  titulo_ui = find(:xpath, '/html/body/table/tbody/tr/td[1]/h1')
  texto = titulo_ui.text.strip
  if texto != titulo_esperado
    raise "El título debería ser '#{titulo_esperado}', pero fue '#{texto}'"
  end
end

Then('debería ver el detalle del ítem en la orden') do |table|
  expected_rows = table.hashes 
  
  detail_table = find(:xpath, '/html/body/form/table/tbody/tr[1]/td/div/center/table')

  expected_rows.each do |row_data|
    expected_qty    = row_data['Qty']
    expected_desc   = row_data['Product Description']
    expected_status = row_data['Delivery Status']
    expected_price  = row_data['Unit Price']
    expected_total  = row_data['Total Price']

    row = detail_table.find(:xpath,".//tr[.//a[normalize-space(.)='#{expected_desc}']]")

    expect(row).to have_content(expected_qty)
    expect(row).to have_content(expected_desc)
    expect(row).to have_content(expected_status)
    expect(row).to have_content(expected_price)
    expect(row).to have_content(expected_total)
  end
end

Then('debería ver los totales de la orden:') do |table|
  raw = table.raw
  
  if raw.first.size == 2
    data = raw.to_h
  else
    header_row, values_row = raw
    data = header_row.zip(values_row).to_h
  end

  expected_product_total = data['Product Total']
  expected_sales_tax     = data['Sales Tax']
  expected_shipping      = data['Shipping & Handling']
  expected_grand_total   = data['Grand Total']

  detail_table = find(:xpath, '/html/body/form/table/tbody/tr[1]/td/div/center/table')

  product_total_cell = detail_table.find(:xpath, ".//tr[td[normalize-space(.)='Product Total']]/td[last()]")
  sales_tax_cell     = detail_table.find(:xpath, ".//tr[td[normalize-space(.)='Sales Tax']]/td[last()]")
  shipping_cell      = detail_table.find(:xpath, ".//tr[td[normalize-space(.)='Shipping & Handling']]/td[last()]")
  grand_total_cell   = detail_table.find(:xpath, ".//tr[td[normalize-space(.)='Grand Total']]/td[last()]")

  if product_total_cell.text.strip != expected_product_total
    raise "Product Total should be #{expected_product_total} but was #{product_total_cell.text.strip}"
  end

  if sales_tax_cell.text.strip != expected_sales_tax
    raise "Sales Tax should be #{expected_sales_tax} but was #{sales_tax_cell.text.strip}"
  end

  if shipping_cell.text.strip != expected_shipping
    raise "Shipping & Handling should be #{expected_shipping} but was #{shipping_cell.text.strip}"
  end

  if grand_total_cell.text.strip != expected_grand_total
    raise "Grand Total should be #{expected_grand_total} but was #{grand_total_cell.text.strip}"
  end
end
