# Background: Given estoy en la página principal de GMO
Given('estoy en la página principal de GMO') do
  page.driver.browser.manage.window.maximize
  # Ajusta esta URL si tu magíster usa otra
  visit('http://demo.borland.com/gmopost/')
end

# Background: When hago clic en el botón "About The GMO Site"
When('hago clic en el botón {string}') do |button_text|
  click_button(button_text)
end

# Then debería ver el título "About This Site"
Then('debería ver el título {string}') do |titulo|
  expect(page).to have_content(titulo)
end

# And debería ver la imagen "images/gmo-animate.gif"
Then('debería ver la imagen {string}') do |ruta_imagen|
  # Verifica que exista un <img> cuyo src sea exactamente esa ruta
  expect(page).to have_xpath("//img[@src='#{ruta_imagen}']")
end

# And debería ver la siguiente tabla con tecnologías:
Then('debería ver la siguiente tabla con tecnologías:') do |table|
  # Tabla del escenario en Gherkin → matriz de filas
  tecnologias = table.raw
  # Buscamos la tabla de tecnologías (aquí asumo que es la primera tabla de la página;
  # si tu magíster dio un xpath específico, puedes reemplazar esto por ese xpath absoluto)
  tabla_ui = find(:xpath, '/html/body/div/center/table/tbody')

  # Recorremos cada fila de la tabla del feature
  tecnologias.each do |fila|
    col1, col2 = fila

    # Verificamos que el texto de la primera columna aparezca en la tabla
    expect(tabla_ui).to have_content(col1)

    # La segunda columna puede estar vacía (última fila), por eso este condicional
    if col2 && !col2.strip.empty?
      expect(tabla_ui).to have_content(col2)
    end
  end
end

# # Background: Given I am on the GMO homepage
# Given('I am on the GMO homepage') do
#   visit('http://demo.borland.com/gmopost/')
# end

# # Background: When I click on the "About The GMO Site" button
# When('I click on the {string} button') do |button_text|
#   click_button(button_text)
# end

# # Then I should see the title "About This Site"
# Then('I should see the title {string}') do |title_text|
#   expect(page).to have_content(title_text)
# end

# # And I should see the image "images/gmo-animate.gif"
# Then('I should see the image {string}') do |image_src|
#   expect(page).to have_xpath("//img[contains(@src, '#{image_src}')]")
# end

# # And I should see the following table with technologies:
# Then('I should see the following table with technologies:') do |expected_table|
#   tables = all('table', visible: true)
#   first_cell_text = expected_rows.first.first.strip
#   table = tables.find { |t| t.has_text?(first_cell_text) }


#   actual_rows = table.all('tr').map do |row|
#     row.all('th, td').map { |cell| cell.text.strip }
#   end

#   expected_rows = expected_table.raw
#   expected_rows.each do |expected_row|
#     expect(actual_rows).to include(expected_row)
#   end
# end
