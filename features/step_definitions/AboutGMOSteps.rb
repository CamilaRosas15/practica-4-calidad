# Background: Given estoy en la página principal de GMO
Given('estoy en la página principal de GMO') do
  page.driver.browser.manage.window.maximize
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
  expect(page).to have_xpath("//img[@src='#{ruta_imagen}']")
end

# And debería ver la siguiente tabla con tecnologías:
Then('debería ver la siguiente tabla con tecnologías:') do |table|
  tecnologias = table.raw
  tabla_ui = find(:xpath, '/html/body/div/center/table/tbody')

  tecnologias.each do |fila|
    col1, col2 = fila
    expect(tabla_ui).to have_content(col1)
    if col2 && !col2.strip.empty?
      expect(tabla_ui).to have_content(col2)
    end
  end
end
