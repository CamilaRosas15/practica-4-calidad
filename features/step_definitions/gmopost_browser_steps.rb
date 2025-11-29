Given('abro la pagina de prueba de navegadores de GMO') do
  visit('http://demo.borland.com/gmopost/browser-test.htm')
end

Then('veo la cabecera {string}') do |titulo|
  expect(page).to have_content(titulo)
end

Then('veo los iconos de navegadores y tecnologias') do
  expect(page).to have_css('img[alt="Netscape"]')
  expect(page).to have_css('img[alt="Internet Explorer"]')
  expect(page).to have_css('a[href="javaapplet.htm"] img')
  expect(page).to have_css('a[href="activex.htm"] img')
end

Then('veo el texto animado de advertencia') do
  expect(page).to have_content("Sometimes Even Left and Right Doesn't Mean Anything")
end

When('abro el enlace de {string}') do |destino|
  case destino
  when 'Java Applet'
    find('a[href="javaapplet.htm"]').click
  when 'ActiveX'
    find('a[href="activex.htm"]').click
  else
    raise "Destino no soportado: #{destino}"
  end
end

Then('se muestra la pagina de Java Applet') do
  expect(page.current_url).to match(/javaapplet\.htm/)
  expect(page).to have_content('Sample Java Applet')
end

Then('se muestra la pagina de ActiveX Components') do
  expect(page.current_url).to match(/activex\.htm/)
  expect(page).to have_content('ActiveX TextField')
  expect(page).to have_content('ActiveX ComboBox')
  expect(page).to have_content('ActiveX Button')
end

Then('regreso a la pagina de prueba de navegadores') do
  visit('http://demo.borland.com/gmopost/browser-test.htm')
  expect(page).to have_content('All Browsers Are Not Created Equal')
end

When('activo el boton de alineacion lateral') do
  find('input[name="B2"]').click
  @browser_alert_text = page.driver.browser.switch_to.alert.text
  page.driver.browser.switch_to.alert.accept
end

Then('veo el mensaje de alerta de alineacion y permanezco en la pagina de prueba') do
  expect(@browser_alert_text).to eq('This button AND the GMO image should be on the right edge of the page!')
  expect(page.current_url).to match(/browser-test\.htm/)
  expect(page).to have_css('input[name="I3"][type="image"]')
end
