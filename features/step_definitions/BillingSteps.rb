# Then debería ver el titulo de Billing Information
Then('debería ver el titulo de Billing Information') do
  titulo = find(:xpath, "/html/body/table/tbody/tr/td[1]/h1")
  texto  = titulo.text.strip
  if texto != 'Billing Information'
    raise "Debería ver 'Billing Information' pero veo '#{texto}'"
  end
end

# When lleno la información de facturación:
When('lleno la información de facturación:') do |table|
  table.hashes.each do |fila|
    campo = fila['Campo'].strip
    valor = fila['Valor']

    case campo
    when 'Name'
      fill_in 'billName', with: valor
    when 'Address'
      fill_in 'billAddress', with: valor
    when 'City'
      fill_in 'billCity', with: valor
    when 'State'
      fill_in 'billState', with: valor
    when 'Zip'
      fill_in 'billZipCode', with: valor
    when 'Phone'
      fill_in 'billPhone', with: valor
    when 'E-mail'
      fill_in 'billEmail', with: valor

    when 'Credit Card'
      find(:xpath, "/html/body/form/table/tbody/tr[2]/td[1]/table/tbody/tr[10]/td[2]/select/option[3]").select_option
    when 'Card Number'
      fill_in 'CardNumber', with: valor
    when 'Expiration'
      fill_in 'CardDate', with: valor

    else
      raise "No conozco el campo de facturación: #{campo}"
    end
  end
end

# When lleno la información de envío:
When('lleno la información de envío:') do |table|
  table.hashes.each do |fila|
    campo = fila['Campo'].strip
    valor = fila['Valor']

    case campo
    when 'Name'
      fill_in 'shipName', with: valor
    when 'Address'
      fill_in 'shipAddress', with: valor
    when 'City'
      fill_in 'shipCity', with: valor
    when 'State'
      fill_in 'shipState', with: valor
    when 'Zip'
      fill_in 'shipZipCode', with: valor
    when 'Phone'
      fill_in 'shipPhone', with: valor
    else
      raise "No conozco el campo de envío: #{campo}"
    end
  end
end

Then('debería ver la confirmación de la orden') do
  expect(page).to have_content('Thank you for shopping with Green Mountain Outpost')
end
